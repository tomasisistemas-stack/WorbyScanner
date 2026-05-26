unit unDMRest;

interface

uses
  System.SysUtils, System.Classes, System.JSON, REST.Types, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, REST.Response.Adapter, REST.Client, Data.Bind.Components,
  Data.Bind.ObjectScope,FMX.Dialogs, FMX.Forms;

type
  TDMRest = class(TDataModule)
    RESTClient: TRESTClient;
    RESTRequest: TRESTRequest;
    RESTResponse: TRESTResponse;
    RESTResponseDataSetAdapter: TRESTResponseDataSetAdapter;
    FDMemTable: TFDMemTable;
  private
    procedure CleartoDefaults;
    { Private declarations }
  public
    { Public declarations }
    function Execute(const AEndPoint : string; AContentType : string; AParams : TStringList; ARequestMethod : TRestRequestMethod = rmGET): boolean;
    function ImprimirEtiqueta(const ACodigoProduto, AQuantidade: string; out AErro: string; const AImpressora: string = ''): Boolean;
    function ObterImpressoraZebra(out ACaminho: string; out AErro: string): Boolean;
    function ListarImpressoras(ALista: TStrings; out AErro: string): Boolean;
    function ObterAlertaEstoqueMinimo(out AMensagem: string; out AErro: string): Boolean;
    function ObterAlertaEstoqueMinimoLista(out AErro: string): Boolean;
    function ImprimirEtiquetasMultiplosProdutos(AItens: TDataSet; const ACampoCodigo, ACampoQuantidade: string;
      out AErro: string; const AImpressora: string = ''): Boolean;

  end;

var
  DMRest: TDMRest;

implementation

{%CLASSGROUP 'FMX.Controls.TControl'}

{$R *.dfm}

const
   //C_BASE_URL = 'http://216.245.209.43';
   //C_BASE_URL = 'http://localhost';
   C_BASE_URL = 'http://plasfan.ddns.com.br';
   //C_BASE_URL = 'http://CLAUDIO-PC';
   C_PORTA = 9001;

procedure TDMRest.CleartoDefaults;
begin
    RESTClient.ResettoDefaults;
    RESTRequest.ResettoDefaults;
    RESTResponse.ResettoDefaults;
end;

function TDMRest.Execute(const AEndPoint : string; AContentType: string; AParams : TStringList; ARequestMethod : TRestRequestMethod = rmGET): boolean;
var
  x : integer;
  RequestParam : TRESTRequestParameter;
  NomeParam, ValorParam : string;
begin
  Result := False;
  try
    CleartoDefaults;
    RESTResponse.ContentType := AContentType;
    RESTClient.BaseURL := format('%s:%d/%s',[C_BASE_URL, C_PORTA, AEndPoint]);
    RESTRequest.Method := ARequestMethod;

    if Assigned(AParams) and (AParams.Text <> '') then
    begin
      for x := 0 to AParams.Count - 1 do
      begin
        NomeParam  := copy(AParams[x], 1, pos(':', aParams[x])-1);
        ValorParam := copy(AParams[x], pos(':', aParams[x])+1, 1000);
        RequestParam := RESTRequest.Params.AddItem;
        RequestParam.Name  := NomeParam;
        RequestParam.Value := ValorParam;

        if AContentType = 'text/html' then
          RequestParam.ContentType := ctTEXT_HTML;

        if AContentType = 'application/json' then
          RequestParam.ContentType := ctAPPLICATION_JSON;

        RequestParam.kind := pkQUERY;
      end;
    end;

    if AContentType = 'application/json' then
      RESTResponseDataSetAdapter.Response := RESTResponse;

    if AContentType = 'text/plain' then
      RESTResponse.ContentType := 'text/plain';

    RESTRequest.Execute;
    Result := (RESTResponse.StatusCode >= 200) and (RESTResponse.StatusCode < 300);
  except
    Result := False;
  end;
end;

function TDMRest.ListarImpressoras(ALista: TStrings; out AErro: string): Boolean;
var
  Params: TStringList;
  JsonVal: TJSONValue;
  JsonArr: TJSONArray;
  I: Integer;
begin
  Result := False;
  AErro := '';
  if ALista = nil then
    Exit;
  ALista.Clear;

  Params := TStringList.Create;
  try
    Execute('impressora/zebra', 'application/json', Params, rmGET);
    if RESTResponse.StatusCode = 200 then
    begin
      JsonVal := TJSONObject.ParseJSONValue(RESTResponse.Content);
      try
        if (JsonVal <> nil) and (JsonVal is TJSONArray) then
        begin
          JsonArr := TJSONArray(JsonVal);
          for I := 0 to JsonArr.Count - 1 do
            ALista.Add(JsonArr.Items[I].Value);
          Result := ALista.Count > 0;
          if not Result then
            AErro := 'Nenhuma impressora encontrada.';
        end
        else
          AErro := 'Resposta invalida ao listar impressoras.';
      finally
        JsonVal.Free;
      end;
    end
    else
    begin
      if Trim(RESTResponse.Content) <> '' then
        AErro := Trim(RESTResponse.Content)
      else
        AErro := 'Falha ao listar impressoras.';
    end;
  finally
    Params.Free;
  end;
end;
function TDMRest.ObterAlertaEstoqueMinimo(out AMensagem: string; out AErro: string): Boolean;
var
  Params: TStringList;
begin
  Result := False;
  AMensagem := '';
  AErro := '';

  Params := TStringList.Create;
  try
    try
      Execute('alerta/estoque-minimo', 'text/plain', Params, rmGET);
      if (RESTResponse.StatusCode = 200) or (RESTResponse.StatusCode = 204) then
      begin
        AMensagem := Trim(RESTResponse.Content);
        Result := True;
      end
      else
      begin
        if Trim(RESTResponse.Content) <> '' then
          AErro := Trim(RESTResponse.Content)
        else
          AErro := 'Falha ao obter alerta de estoque minimo.';
      end;
    except
      on E: Exception do
      begin
        Result := False;
        AErro := E.Message;
      end;
    end;
  finally
    Params.Free;
  end;
end;
function TDMRest.ObterAlertaEstoqueMinimoLista(out AErro: string): Boolean;
var
  Params: TStringList;
begin
  Result := False;
  AErro := '';

  Params := TStringList.Create;
  try
    Execute('alerta/estoque-minimo/lista', 'application/json', Params, rmGET);
    if RESTResponse.StatusCode = 200 then
    begin
      Result := Assigned(FDMemTable) and FDMemTable.Active;
      if not Result then
        AErro := 'Resposta invalida ao obter lista de alerta de estoque minimo.';
    end
    else
    begin
      if Trim(RESTResponse.Content) <> '' then
        AErro := Trim(RESTResponse.Content)
      else
        AErro := 'Falha ao obter lista de alerta de estoque minimo.';
    end;
  finally
    Params.Free;
  end;
end;

function TDMRest.ObterImpressoraZebra(out ACaminho: string; out AErro: string): Boolean;
var
  Params: TStringList;
begin
  Result := False;
  ACaminho := '';
  AErro := '';

  Params := TStringList.Create;
  try
    Execute('impressora/zebra', 'text/html', Params, rmGET);
    if RESTResponse.StatusCode = 200 then
    begin
      ACaminho := Trim(RESTResponse.Content);
      Result := ACaminho <> '';
      if not Result then
        AErro := 'Impressora nao informada.';
    end
    else
    begin
      if Trim(RESTResponse.Content) <> '' then
        AErro := Trim(RESTResponse.Content)
      else
        AErro := 'Falha ao obter impressora.';
    end;
  finally
    Params.Free;
  end;
end;
function TDMRest.ImprimirEtiqueta(const ACodigoProduto, AQuantidade: string; out AErro: string;
  const AImpressora: string): Boolean;
var
  Params: TStringList;
begin
  Result := False;
  AErro := '';

  Params := TStringList.Create;
  try
    Params.Add('cod_produto:' + Trim(ACodigoProduto));
    Params.Add('qtd:' + Trim(AQuantidade));

    if Trim(AImpressora) <> '' then
      Params.Add('impressora:' + Trim(AImpressora));

    Execute('etiqueta/imprimir', 'text/html', Params, rmGET);

    Result := (RESTResponse.StatusCode = 200) and SameText(Trim(RESTResponse.Content), 'OK');
    if not Result then
    begin
      if Trim(RESTResponse.Content) <> '' then
        AErro := Trim(RESTResponse.Content)
      else
        AErro := 'Falha ao imprimir etiqueta.';
    end;
  finally
    Params.Free;
  end;
end;

function TDMRest.ImprimirEtiquetasMultiplosProdutos(AItens: TDataSet; const ACampoCodigo,
  ACampoQuantidade: string; out AErro: string; const AImpressora: string): Boolean;
var
  Bookmark: TBookmark;
  CodigoProduto, Quantidade, ErroItem: string;
begin
  Result := False;
  AErro := '';

  if (AItens = nil) or (not AItens.Active) then
  begin
    AErro := 'Lista de itens nao esta disponivel para impressao.';
    Exit;
  end;

  Bookmark := nil;
  try
    if not AItens.IsEmpty then
      Bookmark := AItens.GetBookmark;

    AItens.DisableControls;
    try
      AItens.First;
      while not AItens.Eof do
      begin
        CodigoProduto := Trim(AItens.FieldByName(ACampoCodigo).AsString);
        Quantidade := Trim(AItens.FieldByName(ACampoQuantidade).AsString);

        if (CodigoProduto <> '') and (StrToIntDef(Quantidade, 0) > 0) then
        begin
          if not ImprimirEtiqueta(CodigoProduto, Quantidade, ErroItem, AImpressora) then
          begin
            AErro := Format('Produto %s: %s', [CodigoProduto, ErroItem]);
            Exit;
          end;
        end;

        AItens.Next;
      end;
    finally
      if Assigned(Bookmark) and AItens.BookmarkValid(Bookmark) then
        AItens.GotoBookmark(Bookmark);

      if Assigned(Bookmark) then
        AItens.FreeBookmark(Bookmark);

      AItens.EnableControls;
    end;
  except
    on E: Exception do
    begin
      AErro := E.Message;
      Exit;
    end;
  end;

  Result := True;
end;


end.






