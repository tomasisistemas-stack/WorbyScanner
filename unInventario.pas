unit unInventario;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, System.NetEncoding,
  Data.DB,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Surfaces, FMX.Dialogs, FMX.Objects,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Layouts, FMX.ListBox, FMX.Edit, unfuncoes;

type
  TfrmInventario = class(TForm)
    ltop: TLayout;
    Rectangle1: TRectangle;
    lbMenu: TLabel;
    imgMenu: TImage;
    ListBox1: TListBox;
    ListBoxItem1: TListBoxItem;
    lbDescProduto: TListBoxItem;
    ListBoxItem2: TListBoxItem;
    lbUnidade: TListBoxItem;
    ListBoxItem3: TListBoxItem;
    lbQtdeEstoque: TListBoxItem;
    ListBoxItem4: TListBoxItem;
    lbQtdReservada: TListBoxItem;
    lbPreco: TListBoxItem;
    Layout1: TLayout;
    Rectangle2: TRectangle;
    ImgVoltar: TImage;
    ImgSalvar: TImage;
    Layout2: TLayout;
    edAcerto: TEdit;
    RoundRect5: TRoundRect;
    lbMensagem: TLabel;
    imgProduto: TImage;
    procedure ImgVoltarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ApplyLargeScreenScale;
    procedure ImgSalvarClick(Sender: TObject);
  private
    FScaledLargeScreen: Boolean;
    procedure CarregarDadosProduto;
    procedure LimparCampos;
    procedure AcertoEstoque;
    { Private declarations }
  public
    { Public declarations }
    codebar, codigo : string;
  end;

var
  frmInventario: TfrmInventario;

implementation

{$R *.fmx}

uses
   unDMRest, Loading, unPrincipal, unSafeArea;

function IsImageBytes(const B: TBytes): Boolean;
begin
  Result := False;
  if Length(B) < 4 then
    Exit;
  if (B[0] = $FF) and (B[1] = $D8) then
    Exit(True); // JPG
  if (B[0] = 137) and (B[1] = 80) and (B[2] = 78) and (B[3] = 71) then
    Exit(True); // PNG
  if (B[0] = 71) and (B[1] = 73) and (B[2] = 70) then
    Exit(True); // GIF
  if (B[0] = 66) and (B[1] = 77) then
    Exit(True); // BMP
end;

function CleanBase64(const S: string): string;
var
  I: Integer;
  Ch: Char;
begin
  Result := '';
  for I := 1 to Length(S) do
  begin
    Ch := S[I];
    if CharInSet(Ch, ['A'..'Z','a'..'z','0'..'9','+','/','=']) then
      Result := Result + Ch;
  end;
end;


procedure TfrmInventario.FormShow(Sender: TObject);
begin
  ApplySafeArea(Self);
  ApplyLargeScreenScale;
  CarregarDadosProduto;
end;

procedure TfrmInventario.ImgSalvarClick(Sender: TObject);
begin
  lbMensagem.Visible := false;

  if trim(edAcerto.Text) = '' then
  begin
    lbMensagem.Visible := true;
    lbMensagem.Text := 'É necessário preencher o valor do acerto!';
    edacerto.setfocus;
    exit;
  end;

  AcertoEstoque;
end;

procedure TfrmInventario.ImgVoltarClick(Sender: TObject);
begin
  close;
end;

procedure TfrmInventario.LimparCampos;
begin
  lbDescProduto.Text := '';
  lbQtdeEstoque.Text := '';
  lbQtdReservada.Text := '';
  lbUnidade.Text := '';
  lbPreco.Text := '';
end;


procedure TfrmInventario.CarregarDadosProduto;
var
  DM : TDMRest;
  sParams : TStringList;
  ImgField: TField;
  vImg: TBytes;
  sBase: string;
  bs: TBytesStream;
  Surf: TBitmapSurface;
begin
 // TLoading.show(frmInventario, 'Carregando...');
{  TThread.CreateAnonymousThread(procedure
  begin        }
    if not ChecarConexao then exit;
    LimparCampos;
    DM := TDMRest.Create(nil);
    sParams := TStringList.Create;
    sParams.Add('codebar:'+codebar);
    dm.Execute('codigobarra', 'application/json', sParams);
    codigo := dm.FDMemTable.FieldByName('codProduto').AsString;
    lbDescProduto.Text := dm.FDMemTable.FieldByName('produto').AsString;
    lbQtdeEstoque.Text := dm.FDMemTable.FieldByName('qtdEstoque').AsString;
    lbQtdReservada.Text := dm.FDMemTable.FieldByName('qtdReservado').AsString;
    lbUnidade.Text := dm.FDMemTable.FieldByName('unidade').AsString;
    lbPreco.Text := formatfloat('R$ #,###,##0.00', dm.FDMemTable.FieldByName('precoVenda').AsFloat);

    ImgField := dm.FDMemTable.FindField('imagem_bd');
    if ImgField = nil then
      ImgField := dm.FDMemTable.FindField('imagemBd');
    if ImgField = nil then
      ImgField := dm.FDMemTable.FindField('imagem');

    SetLength(vImg, 0);
    if (ImgField <> nil) and (not ImgField.IsNull) then
    begin
      if ImgField is TBlobField then
      begin
        vImg := TBlobField(ImgField).AsBytes;
        if (Length(vImg) > 0) and (not IsImageBytes(vImg)) then
        begin
          sBase := CleanBase64(TEncoding.ASCII.GetString(vImg));
          try
            vImg := TNetEncoding.Base64.DecodeStringToBytes(sBase);
          except
            SetLength(vImg, 0);
          end;
        end;
      end
      else
      begin
        sBase := CleanBase64(ImgField.AsString);
        try
          vImg := TNetEncoding.Base64.DecodeStringToBytes(sBase);
        except
          SetLength(vImg, 0);
        end;
      end;
    end;

    if Assigned(imgProduto) and (Length(vImg) > 0) and IsImageBytes(vImg) then
    begin
      bs := TBytesStream.Create(vImg);
      Surf := TBitmapSurface.Create;
      try
        bs.Position := 0;
        if TBitmapCodecManager.LoadFromStream(bs, Surf) then
          imgProduto.Bitmap.Assign(Surf);
      finally
        Surf.Free;
        bs.Free;
      end;
    end;

  {
    TThread.Synchronize(nil, procedure
    begin
      tLoading.Hide;
    end);

  end).start;   }
end;

procedure TfrmInventario.AcertoEstoque;
var
  DM : TDMRest;
  sParams : TStringList;
  ImgField: TField;
  vImg: TBytes;
  sBase: string;
  bs: TBytesStream;
  Surf: TBitmapSurface;
begin
  if not ChecarConexao then exit;
  DM := TDMRest.Create(nil);
  sParams := TStringList.Create;

  sParams.Add('CodProd:' + codigo);
  sParams.Add('Usuario:' + frmprincipal.usuario);
  sParams.Add('QtdEstoque:' + edAcerto.Text);

  DM.Execute('acertoestoque', 'text/html', sParams);

  if DM.RESTResponse.Content = 'OK' then
  begin
    lbMensagem.Text := 'Acerto efetuado com sucesso!';
    frmPrincipal.CarregarListaInventario;
    close;
  end
  else
    lbMensagem.Text := 'Erro ao efetuar o estoque!';

end;
procedure TfrmInventario.ApplyLargeScreenScale;
var
  I: Integer;
  C: TComponent;
  Scale: Single;
begin
  if FScaledLargeScreen then
    Exit;
  if (Screen.Width < 1000) and (Screen.Height < 2000) then
    Exit;
  Scale := 1.03;
  for I := 0 to ComponentCount - 1 do
  begin
    C := Components[I];
    if C is TTextControl then
      TTextControl(C).Font.Size := TTextControl(C).Font.Size * Scale
  end;
  FScaledLargeScreen := True;
end;


end.



