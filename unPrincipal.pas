unit unPrincipal;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.NetEncoding, System.Variants, System.Math,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Surfaces, FMX.Dialogs, FMX.Objects,
  ZXing.BarcodeFormat, ZXing.ReadResult, ZXing.ScanManager,   System.Permissions,
  FMX.Controls.Presentation, FMX.Edit, FMX.Layouts, FMX.StdCtrls, FMX.TabControl,
  FMX.Platform, FMX.Media, FMX.ListView.Types, FMX.ListView.Appearances,
  FMX.ListView.Adapters.Base, FMX.ListView, FMX.ListBox, FMX.DateTimeCtrls,
  System.ImageList, FMX.ImgList, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Data.Bind.EngExt, Fmx.Bind.DBEngExt, System.Rtti, System.Bindings.Outputs, System.StrUtils, System.Generics.Collections,
  Fmx.Bind.Editors, Data.Bind.Components, Data.Bind.DBScope, Data.Bind.Controls,
  Fmx.Bind.Navigator, System.Notification, unDMRest, unFuncoes, unSafeArea;

type
  TfrmPrincipal = class(TForm)
    lbottom: TLayout;
    ImInventario: TImage;
    rIventario: TRectangle;
    rProdutos: TRectangle;
    ImProdutos: TImage;
    rEntradas: TRectangle;
    ImEntradas: TImage;
    lyImpressao: TLayout;
    rImpressao: TRectangle;
    imImpressao: TImage;
    lbImpressao: TLabel;
    rSaidas: TRectangle;
    ImSaidas: TImage;
    lbIventario: TLabel;
    lbProdutos: TLabel;
    lbEntradas: TLabel;
    lbSaidas: TLabel;
    ltop: TLayout;
    Rectangle1: TRectangle;
    imgMenu: TImage;
    lbMenu: TLabel;
    tcMenu: TTabControl;
    tbProdutos: TTabItem;
    tbInventario: TTabItem;
    tbEntrada: TTabItem;
    tbSaida: TTabItem;
    tbImpressao: TTabItem;
    layCodeBarProdutos: TLayout;
    edcodebarProdutos: TEdit;
    edCodigoProdutos: TEdit;
    lvProdutosBusca: TListView;
    imScannerProdutos: TImage;
    VertScrollBox1: TVertScrollBox;
    RoundRect1: TRoundRect;
    layCodeBarInventario: TLayout;
    RoundRect2: TRoundRect;
    edcodebarInventario: TEdit;
    imScannerInventario: TImage;
    layPeriodo: TLayout;
    LayDtIni: TLayout;
    LayDtFim: TLayout;
    RoundRect3: TRoundRect;
    RoundRect4: TRoundRect;
    edDtIniInv: TDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    edDtFimInv: TDateEdit;
    Layout1: TLayout;
    RoundRect5: TRoundRect;
    edDescIventario: TEdit;
    imgPesqInventario: TImage;
    lvInventario: TListView;
    Layout3: TLayout;
    RoundRect7: TRoundRect;
    imgPesqEntrada: TImage;
    Layout4: TLayout;
    Layout5: TLayout;
    RoundRect8: TRoundRect;
    edDtIniEnt: TDateEdit;
    Label3: TLabel;
    Layout6: TLayout;
    RoundRect9: TRoundRect;
    Label4: TLabel;
    edDtFimEnt: TDateEdit;
    lvEntrada: TListView;
    lvImpressao: TListView;
    RoundRect6: TRoundRect;
    EdFornecedor: TEdit;
    edNrOC: TEdit;
    lyProdutos: TLayout;
    lyInventario: TLayout;
    lySaidas: TLayout;
    lyEntradas: TLayout;
    rfundo: TRectangle;
    RecListaImpressao: TRectangle;
    recSelecionados: TRectangle;
    RoundRect12: TRoundRect;
    imgProdutosDet: TImage;
    lySair: TLayout;
    imSair: TImage;
    lbSair: TLabel;
    rSair: TRectangle;
    lyListInvent: TLayout;
    ImgCheck: TImage;
    tbAvisoEstoque: TTabItem;
    lyAvisoEstoque: TLayout;
    rAvisoEstoque: TRectangle;
    lvAvisoEstoque: TListView;
    ImAviso: TImage;
    Label5: TLabel;
    CameraComponent: TCameraComponent;
    imgProduto: TImage;
    imgCameraInventario: TImage;
    imgCameraProdutos: TImage;
    procedure rProdutosClick(Sender: TObject);
    procedure rIventarioClick(Sender: TObject);
    procedure rEntradasClick(Sender: TObject);
    procedure rSaidasClick(Sender: TObject);
    procedure imScannerProdutosClick(Sender: TObject);
    procedure CameraComponentSampleBufferReady(Sender: TObject;
      const ATime: TMediaTime);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure edcodebarProdutosChange(Sender: TObject);
    procedure imgPesqInventarioClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure edcodebarInventarioChange(Sender: TObject);
    procedure imScannerInventarioClick(Sender: TObject);
    procedure lvInventarioItemClick(const Sender: TObject;
      const AItem: TListViewItem);
    procedure lvInventarioUpdateObjects(const Sender: TObject;
      const AItem: TListViewItem);
    procedure lvImpressaoItemClick(const Sender: TObject; const AItem: TListViewItem);
    procedure lvImpressaoUpdateObjects(const Sender: TObject; const AItem: TListViewItem);
    procedure lvSelecionadosItemClick(const Sender: TObject; const AItem: TListViewItem);
    procedure lvSelecionadosUpdateObjects(const Sender: TObject; const AItem: TListViewItem);
    procedure lvAvisoEstoqueUpdateObjects(const Sender: TObject; const AItem: TListViewItem);
    procedure lvSelecionadosItemClickEx(const Sender: TObject; const AItem: TListViewItem; const ALocal, AScreen: TPointF);
    procedure lvSelecionadosMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Single);
    procedure imgPesqEntradaClick(Sender: TObject);
    procedure imImpressaoClick(Sender: TObject);
    procedure imScannerImpressaoClick(Sender: TObject);
    procedure imgPesqImpressaoClick(Sender: TObject);
    procedure btnAplicarQtdClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnLimparImpressaoClick(Sender: TObject);
    procedure imgProdutosDetClick(Sender: TObject);
    procedure imSairClick(Sender: TObject);
    procedure ImAvisoClick(Sender: TObject);
    procedure rAvisoEstoqueClick(Sender: TObject);
  private
    fPermissionCamera: String;
    fPermissionNotificacao: String;
    fScanInProgress: Boolean;
    fFrameTake: Integer;
    fScanAttempts: Integer;
    fScanBitmap: TBitmap;
    FEdCodebarImpressao: TEdit;
    FEdCodigoImpressao: TEdit;
    FImScannerImpressao: TImage;
    FImgPesqImpressao: TImage;
    FImgCameraImpressao: TImage;
    FListaImpressao: TListView;
    FListaImpressaoSelecionados: TListView;
    FcbImpressora: TComboBox;
    FDMemTableInv: TFDMemTable;
    FDMemTableEnt: TFDMemTable;
    FImgProdutoDefault: TBitmap;
    FImgExcluir: TBitmap;
    FListaProdutosBusca: TListView;
    FCarregandoListaProdutos: Boolean;
    FUltimaPesquisaProdutos: string;

    FBloquearPesquisaImpressao: Boolean;
    FBtnAplicarQtd: TButton;
    FIgnoreNextSelecionadosClick: Boolean;
    FLastSelDownPoint: TPointF;
    FScaledLargeScreen: Boolean;
    FNotificationCenter: TNotificationCenter;
    FTimerAlertaEstoque: TTimer;
    FUltimoAlertaEstoque: string;
    FPermissaoNotificacaoConcedida: Boolean;
    FAtualizandoAvisoEstoque: Boolean;
    procedure CarregarMenu(Menu: Integer);
    procedure CameraPermissionRequestResult(Sender: TObject;
      const APermissions: TClassicStringDynArray;
      const AGrantResults: TClassicPermissionStatusDynArray);
    procedure NotificacaoPermissionRequestResult(Sender: TObject;
      const APermissions: TClassicStringDynArray;
      const AGrantResults: TClassicPermissionStatusDynArray);
    procedure ExplainReason(Sender: TObject; const APermissions: TClassicStringDynArray;
      const APostRationaleProc: TProc);
    procedure ParseImage(const ABitmap: TBitmap);
    procedure ShowQtdDialog(const Initial: string; const AOnOk: TProc<Integer>);
    function AppEvent(AAppEvent: TApplicationEvent; AContext: TObject): Boolean;
    procedure BuscarProdutoPorCodeBar;
    procedure ConfigurarBuscaProdutos;
    procedure AtualizarBoundsBuscaProdutos;
    procedure CarregarListaProdutos(const AFiltroCodigoOuDescricao, ACodebar: string);
    procedure lvProdutosBuscaItemClick(const Sender: TObject; const AItem: TListViewItem);
    procedure lvProdutosBuscaUpdateObjects(const Sender: TObject; const AItem: TListViewItem);
    procedure AbrirDetalheProdutoPorCodigo(const ACodigoProduto: string; const ACodebar: string = '');
    procedure CarregarListaImpressao(const AFiltroDescricaoOuCodigo, ACodebar: string);
    procedure edCodeBarImpressaoChange(Sender: TObject);
    function GetListaItemString(const AItem: TListViewItem; const AIndex: string): string;
    procedure SetListaItemString(const AItem: TListViewItem; const AIndex, AValue: string);
    function FindSelecionadoPorCod(const ACod: string): TListViewItem;
    procedure AdicionarOuAtualizarSelecionado(const ACod, ADesc, AQtd, ACodebar, AImgBase64: string);
    procedure CarregarImpressoras;
    procedure SetListItemImage(const AItem: TListViewItem; const ABase64: string);

    procedure LimparCampos;
    procedure CarregarListaEntrada;
    procedure ApplyLargeScreenScale;
    procedure TimerAlertaEstoqueTimer(Sender: TObject);
    procedure VerificarAlertaEstoque(const ANotificar: Boolean = True);
    function EnviarNotificacaoAlertaEstoque(const AMensagem: string): Boolean;
    procedure AtualizarAvisoEstoqueAsync(const ANotificar: Boolean);
    procedure AtualizarListaAvisoEstoqueApi;
    { Private declarations }
  public
    { Public declarations }
    usuario : string;
    procedure CarregarListaInventario;
  end;

var
  frmPrincipal: TfrmPrincipal;
  img : Timage;
  edcodebar : tedit;

implementation

{$R *.fmx}

uses

{$IFDEF ANDROID}
  Androidapi.Helpers,
  Androidapi.JNI.JavaTypes,
  Androidapi.JNI.Os,
{$ENDIF}
  FMX.DialogService,
  FMX.DialogService.Async,
  unInventario,
  unProdutoDetalhe,
  Loading;

type
  TQtyDialogHelper = class
  private
    FOwner: TfrmPrincipal;
    FLayout: TLayout;
    FBack: TRectangle;
    FPanel: TRectangle;
    FEdit: TEdit;
    FBtnOk: TButton;
    FBtnCancel: TButton;
    FOnOk: TProc<Integer>;
    procedure BtnOkClick(Sender: TObject);
    procedure BtnCancelClick(Sender: TObject);
  public
    constructor Create(AOwner: TfrmPrincipal; const Initial: string; const AOnOk: TProc<Integer>);
    destructor Destroy; override;
  end;
type
  TProdutoBuscaLinha = class
  public
    Cod: string;
    Nome: string;
    Barra: string;
    ImgBytes: TBytes;
    Estoque: string;
    Reservado: string;
    EstoqueMin: string;
    EstoqueMax: string;
  end;
  TMainThreadCall = class
  private
    FProc: TProc;
    procedure Execute;
  public
    constructor Create(const AProc: TProc);
    class procedure Queue(const AProc: TProc);
    class procedure Synchronize(const AProc: TProc);
  end;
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
    if (Ch in ['A'..'Z','a'..'z','0'..'9','+','/','=']) then
      Result := Result + Ch;
  end;
end;

function FindImageField(const ADataSet: TDataSet): TField;
const
  Names: array[0..5] of string = (
    'imagem_bd',
    'imagemBd',
    'imagem',
    'imagem_produto',
    'img',
    'foto'
  );
var
  I: Integer;
begin
  Result := nil;
  if ADataSet = nil then
    Exit;

  for I := Low(Names) to High(Names) do
  begin
    Result := ADataSet.FindField(Names[I]);
    if Result <> nil then
      Exit;
  end;
end;
function ColorDiff(const C1, C2: TAlphaColor): Integer;
var
  R1, G1, B1, R2, G2, B2: Integer;
begin
  R1 := (C1 shr 16) and $FF;
  G1 := (C1 shr 8) and $FF;
  B1 := C1 and $FF;

  R2 := (C2 shr 16) and $FF;
  G2 := (C2 shr 8) and $FF;
  B2 := C2 and $FF;

  Result := Abs(R1 - R2) + Abs(G1 - G2) + Abs(B1 - B2);
end;


procedure ForceOpaqueBitmap(const ABmp: TBitmap);
var
  Data: TBitmapData;
  X, Y: Integer;
  C: TAlphaColor;
begin
  if (ABmp = nil) or ABmp.IsEmpty then
    Exit;

  if not ABmp.Map(TMapAccess.ReadWrite, Data) then
    Exit;
  try
    for Y := 0 to ABmp.Height - 1 do
      for X := 0 to ABmp.Width - 1 do
      begin
        C := Data.GetPixel(X, Y);
        Data.SetPixel(X, Y, C or $FF000000);
      end;
  finally
    ABmp.Unmap(Data);
  end;
end;
procedure AutoCropBackground(const ABmp: TBitmap);
var
  Data: TBitmapData;
  Bg: TAlphaColor;
  X, Y: Integer;
  MinX, MinY, MaxX, MaxY: Integer;
  Found: Boolean;
  SrcRect: TRectF;
  Tmp: TBitmap;
begin
  if (ABmp = nil) or ABmp.IsEmpty then
    Exit;

  if not ABmp.Map(TMapAccess.Read, Data) then
    Exit;
  try
    Bg := Data.GetPixel(0, 0);
    MinX := ABmp.Width;
    MinY := ABmp.Height;
    MaxX := -1;
    MaxY := -1;
    Found := False;

    for Y := 0 to ABmp.Height - 1 do
      for X := 0 to ABmp.Width - 1 do
        if ColorDiff(Data.GetPixel(X, Y), Bg) > 24 then
        begin
          if X < MinX then MinX := X;
          if Y < MinY then MinY := Y;
          if X > MaxX then MaxX := X;
          if Y > MaxY then MaxY := Y;
          Found := True;
        end;
  finally
    ABmp.Unmap(Data);
  end;

  if not Found then
    Exit;

  if (MinX <= 0) and (MinY <= 0) and (MaxX >= ABmp.Width - 1) and (MaxY >= ABmp.Height - 1) then
    Exit;

  SrcRect := RectF(MinX, MinY, MaxX + 1, MaxY + 1);
  Tmp := TBitmap.Create;
  try
    Tmp.SetSize(Round(SrcRect.Width), Round(SrcRect.Height));
    if Tmp.Canvas.BeginScene then
    try
      Tmp.Canvas.Clear(0);
      Tmp.Canvas.DrawBitmap(ABmp, SrcRect, RectF(0, 0, Tmp.Width, Tmp.Height), 1, True);
    finally
      Tmp.Canvas.EndScene;
    end;
    ABmp.Assign(Tmp);
  finally
    Tmp.Free;
  end;
end;

{ TMainThreadCall }

constructor TMainThreadCall.Create(const AProc: TProc);
begin
  inherited Create;
  FProc := AProc;
end;

procedure TMainThreadCall.Execute;
begin
  try
    if Assigned(FProc) then
      FProc();
  finally
    Free;
  end;
end;

class procedure TMainThreadCall.Queue(const AProc: TProc);
var
  C: TMainThreadCall;
begin
  C := TMainThreadCall.Create(AProc);
  TThread.Queue(nil, C.Execute);
end;

class procedure TMainThreadCall.Synchronize(const AProc: TProc);
var
  C: TMainThreadCall;
begin
  C := TMainThreadCall.Create(AProc);
  TThread.Synchronize(nil, C.Execute);
end;
{ TQtyDialogHelper }

constructor TQtyDialogHelper.Create(AOwner: TfrmPrincipal; const Initial: string; const AOnOk: TProc<Integer>);
var
  PanelWidth: Single;
  BtnWidth: Single;
begin
  inherited Create;
  FOwner := AOwner;
  FOnOk := AOnOk;

  FLayout := TLayout.Create(FOwner);
  FLayout.Parent := FOwner;
  FLayout.Align := TAlignLayout.Contents;
  FLayout.Stored := False;

  FBack := TRectangle.Create(FOwner);
  FBack.Parent := FLayout;
  FBack.Align := TAlignLayout.Contents;
  FBack.Fill.Kind := TBrushKind.Solid;
  FBack.Fill.Color := $88000000;
  FBack.Stroke.Kind := TBrushKind.None;

  FPanel := TRectangle.Create(FOwner);
  FPanel.Parent := FLayout;
  FPanel.Fill.Kind := TBrushKind.Solid;
  FPanel.Fill.Color := TAlphaColorRec.White;
  FPanel.Stroke.Kind := TBrushKind.None;
  FPanel.XRadius := 10;
  FPanel.YRadius := 10;

  PanelWidth := 360;
  if (FOwner.Width * 0.9) < PanelWidth then
    PanelWidth := FOwner.Width * 0.9;
  FPanel.SetBounds((FOwner.Width - PanelWidth) / 2, (FOwner.Height - 160) / 2, PanelWidth, 160);

  FEdit := TEdit.Create(FOwner);
  FEdit.Parent := FPanel;
  FEdit.Position.X := 12;
  FEdit.Position.Y := 12;
  FEdit.Width := FPanel.Width - 24;
  FEdit.Height := 40;
  FEdit.Text := Initial;
  FEdit.SelectAll;
  FEdit.KeyboardType := TVirtualKeyboardType.NumberPad;
  FEdit.FilterChar := '0123456789';

  BtnWidth := (FPanel.Width - 36) / 2;

  FBtnCancel := TButton.Create(FOwner);
  FBtnCancel.Parent := FPanel;
  FBtnCancel.Text := 'Cancelar';
  FBtnCancel.SetBounds(12, 100, BtnWidth, 40);
  FBtnCancel.OnClick := BtnCancelClick;

  FBtnOk := TButton.Create(FOwner);
  FBtnOk.Parent := FPanel;
  FBtnOk.Text := 'OK';
  FBtnOk.SetBounds(24 + BtnWidth, 100, BtnWidth, 40);
  FBtnOk.OnClick := BtnOkClick;
end;

destructor TQtyDialogHelper.Destroy;
begin
  FLayout.Free;
  inherited;
end;

procedure TQtyDialogHelper.BtnCancelClick(Sender: TObject);
begin
  Free;
end;

procedure TQtyDialogHelper.BtnOkClick(Sender: TObject);
var
  QtdLocal: Integer;
begin
  QtdLocal := StrToIntDef(Trim(FEdit.Text), 0);
  if QtdLocal <= 0 then
    QtdLocal := 1;
  if Assigned(FOnOk) then
    FOnOk(QtdLocal);
  Free;
end;

function ImageFieldToBase64(const ImgField: TField): string;
var
  Bytes: TBytes;
  S: string;
begin
  Result := '';
  if (ImgField = nil) or ImgField.IsNull then
    Exit;

  if ImgField is TBlobField then
  begin
    Bytes := TBlobField(ImgField).AsBytes;
    if (Length(Bytes) > 0) and IsImageBytes(Bytes) then
      Exit(CleanBase64(TNetEncoding.Base64.EncodeBytesToString(Bytes)));

    if Length(Bytes) > 0 then
    begin
      S := CleanBase64(TEncoding.ASCII.GetString(Bytes));
      try
        Bytes := TNetEncoding.Base64.DecodeStringToBytes(S);
      except
        SetLength(Bytes, 0);
      end;

      if (Length(Bytes) > 0) and IsImageBytes(Bytes) then
        Exit(CleanBase64(TNetEncoding.Base64.EncodeBytesToString(Bytes)));
    end;
  end
  else
  begin
    S := CleanBase64(ImgField.AsString);
    if S <> '' then
      Result := S;
  end;
end;

procedure TfrmPrincipal.CameraComponentSampleBufferReady(Sender: TObject;
  const ATime: TMediaTime);
var
  LScanBitmap: TBitmap;
begin
  TMainThreadCall.Synchronize(
  procedure
  begin
    if fScanInProgress or (img = nil) or (edcodebar = nil) or
      (not Assigned(CameraComponent)) or (not CameraComponent.Active) then
      Exit;

    { This code will take every 6 frame to keep the preview responsive. }
    inc(fFrameTake);
    if (fFrameTake mod 6 <> 0) then
    begin
      exit;
    end;

    LScanBitmap := nil;
    fScanInProgress := True;
    LScanBitmap := TBitmap.Create;
    try
      CameraComponent.SampleBufferToBitmap(LScanBitmap, True);

      if Assigned(img) then
        img.Bitmap.Assign(LScanBitmap);

      ParseImage(LScanBitmap);
      LScanBitmap := nil;
    except
      fScanInProgress := False;
      FreeAndNil(LScanBitmap);
    end;
  end);
end;

procedure TfrmPrincipal.ParseImage(const ABitmap: TBitmap);
begin

  TThread.CreateAnonymousThread(
    procedure
    var
      ReadResult: TReadResult;
      ScanManager: TScanManager;

    begin
      ReadResult := nil;
      ScanManager := nil;
      try
        ScanManager := TScanManager.Create(TBarcodeFormat.Auto, nil);

        try

          ReadResult := ScanManager.Scan(ABitmap);

        except
          on E: Exception do
          begin

            TMainThreadCall.Queue(
              procedure
              begin
                if Assigned(edcodebar) then
                  edcodebar.Text := '';
              end);

            exit;
          end;

        end;

        TMainThreadCall.Synchronize(
          procedure
          begin

            if (edcodebar = nil) or (img = nil) or (not Assigned(CameraComponent)) then
              Exit;

            if (ReadResult <> nil) then
            begin
              edcodebar.Text := ReadResult.Text;
              CameraComponent.Active := false;
              img.Visible := false;
              fScanAttempts := 0;
              //BuscarProdutoPorCodeBar;
            end
            else begin
              Inc(fScanAttempts);
              if fScanAttempts >= 120 then
              begin
                CameraComponent.Active := false;
                img.Visible := false;
                edcodebar.Text := '';
                fScanAttempts := 0;
              end;
            end;

          end);
      finally
        if ReadResult <> nil then
          FreeAndNil(ReadResult);

        FreeAndNil(ScanManager);
        ABitmap.Free;
        fScanInProgress := false;
      end;

    end).Start();

end;
procedure TfrmPrincipal.CarregarListaInventario;
var
  DtIni, DtFim, DescTxt, CodebarTxt: string;
begin
  if not ChecarConexao then
    Exit;

  DtIni := FormatDateTime('dd/mm/yyyy', edDtIniInv.Date);
  DtFim := FormatDateTime('dd/mm/yyyy', edDtFimInv.Date);
  DescTxt := Trim(edDescIventario.Text);
  CodebarTxt := Trim(edcodebarInventario.Text);

  TLoading.Show(frmPrincipal, 'Carregando...');
  TThread.CreateAnonymousThread(
    procedure
    var
      DM: TDMRest;
      SParams: TStringList;
      Rows: TStringList;
      RowsText: string;
      FNome, FEstoque, FBarra, FCod, FDtAcerto, FImg: TField;
      LErro: string;
    begin
      DM := TDMRest.Create(nil);
      SParams := TStringList.Create;
      Rows := TStringList.Create;
      RowsText := '';
      LErro := '';
      try
        SParams.Add('dt_ini:' + DtIni);
        SParams.Add('dt_fim:' + DtFim);
        SParams.Add('desc:' + DescTxt);
        SParams.Add('codebar:' + CodebarTxt);

        try
          DM.Execute('inventario', 'application/json', SParams);
          if Assigned(DM.FDMemTable) and DM.FDMemTable.Active then
          begin
            DM.FDMemTable.First;
            while not DM.FDMemTable.Eof do
            begin
              FNome := DM.FDMemTable.FindField('nom_produto');
              if FNome = nil then FNome := DM.FDMemTable.FindField('nomProduto');
              FEstoque := DM.FDMemTable.FindField('qtd_estoque');
              if FEstoque = nil then FEstoque := DM.FDMemTable.FindField('qtdEstoque');
              FBarra := DM.FDMemTable.FindField('codigo_barra');
              if FBarra = nil then FBarra := DM.FDMemTable.FindField('codigoBarra');
              FCod := DM.FDMemTable.FindField('cod_produto');
              if FCod = nil then FCod := DM.FDMemTable.FindField('codProduto');
              FDtAcerto := DM.FDMemTable.FindField('data_acerto');
              if FDtAcerto = nil then FDtAcerto := DM.FDMemTable.FindField('dataAcerto');
              FImg := FindImageField(DM.FDMemTable);

              Rows.Add(
                IfThen(FCod <> nil, FCod.AsString, '') + #1 +
                IfThen(FNome <> nil, FNome.AsString, '') + #1 +
                IfThen(FEstoque <> nil, FEstoque.AsString, '') + #1 +
                IfThen(FBarra <> nil, FBarra.AsString, '') + #1 +
                IfThen(FDtAcerto <> nil, FDtAcerto.AsString, '') + #1 +
                ImageFieldToBase64(FImg)
              );
              DM.FDMemTable.Next;
            end;
          end;
        except
          on E: Exception do
            LErro := E.Message;
        end;

        RowsText := Rows.Text;

        TMainThreadCall.Queue(
          procedure
          var
            I: Integer;
            Parts: TArray<string>;
            Item: TListViewItem;
            TempRows: TStringList;
          begin
            TempRows := TStringList.Create;
            try
              TempRows.Text := RowsText;

              if csDestroying in ComponentState then
                Exit;

              if LErro <> '' then
                TDialogService.ShowMessage('Falha ao carregar inventario: ' + LErro);

              if Assigned(lvInventario) then
              begin
                lvInventario.BeginUpdate;
                try
                  lvInventario.Items.Clear;
                  for I := 0 to TempRows.Count - 1 do
                  begin
                    Parts := SplitString(TempRows[I], #1);
                    if Length(Parts) < 6 then
                      Continue;

                    Item := lvInventario.Items.Add;
                    Item.Text := Parts[1];
                    SetListaItemString(Item, 'CodProduto', Parts[0]);
                    SetListaItemString(Item, 'Produto', Parts[1]);
                    SetListaItemString(Item, 'Estoque', Parts[2]);
                    SetListaItemString(Item, 'Codebar', Parts[3]);
                    SetListaItemString(Item, 'DtAcerto', Parts[4]);
                    SetListaItemString(Item, 'ImgBase64', Parts[5]);
                  end;
                finally
                  lvInventario.EndUpdate;
                end;
              end;

              if Assigned(edcodebarInventario) then
                edcodebarInventario.Text := '';
            finally
              TempRows.Free;
              FCarregandoListaProdutos := False;
              TLoading.Hide;
            end;
          end);
      finally
        Rows.Free;
        SParams.Free;
        DM.Free;
      end;
    end).Start;
end;

procedure TfrmPrincipal.CarregarListaEntrada;
var
  DM: TDMRest;
  SParams: TStringList;
begin
  if not ChecarConexao then
    Exit;

  TLoading.Show(frmPrincipal, 'Carregando...');
  Application.ProcessMessages;
  DM := TDMRest.Create(nil);
  SParams := TStringList.Create;
  try
    FDMemTableEnt.Active := False;
    SParams.Add('dt_ini:' + FormatDateTime('dd/mm/yyyy', edDtIniEnt.Date));
    SParams.Add('dt_fim:' + FormatDateTime('dd/mm/yyyy', edDtFimEnt.Date));
    SParams.Add('nr_oc:' + edNrOC.Text);
    SParams.Add('forn:' + EdFornecedor.Text);

    DM.Execute('ListaOrdemCompras', 'application/json', SParams);
    if Assigned(DM.FDMemTable) and (not DM.FDMemTable.IsEmpty) then
    begin
      FDMemTableEnt.Active := True;
      FDMemTableEnt.CopyDataSet(DM.FDMemTable, [coRestart, coAppend]);
    end;
  finally
    TLoading.Hide;
    SParams.Free;
    DM.Free;
  end;
end;

procedure TfrmPrincipal.ConfigurarBuscaProdutos;
begin
  if not Assigned(tbProdutos) then
    Exit;

  FListaProdutosBusca := lvProdutosBusca;
  if not Assigned(FListaProdutosBusca) then
    Exit;

  //FListaProdutosBusca.ItemAppearance.ItemAppearance := 'ListItemRightDetail';
  FListaProdutosBusca.OnItemClick := lvProdutosBuscaItemClick;
  FListaProdutosBusca.OnUpdateObjects := lvProdutosBuscaUpdateObjects;
  FListaProdutosBusca.Visible := True;
//  FListaProdutosBusca.BringToFront;

  if Assigned(VertScrollBox1) then
    VertScrollBox1.Visible := False;
  if Assigned(imgProduto) then
    imgProduto.Visible := False;
end;

procedure TfrmPrincipal.AtualizarBoundsBuscaProdutos;
begin
  if not Assigned(FListaProdutosBusca) then
    Exit;

  FListaProdutosBusca.Align := TAlignLayout.Client;
  FListaProdutosBusca.BringToFront;
end;

procedure TfrmPrincipal.CarregarListaProdutos(const AFiltroCodigoOuDescricao, ACodebar: string);
var
  Filtro: string;
  Codebar: string;
  ChavePesquisa: string;

  LStream : TMemoryStream;
  LBmp : TBitmap;
  LImgObj: TListItemImage;
begin
  if not ChecarConexao then
    Exit;
  if not Assigned(FListaProdutosBusca) then
    Exit;

  Filtro := Trim(AFiltroCodigoOuDescricao);
  Codebar := Trim(ACodebar);
  if (Filtro = '') and (Codebar = '') then
  begin
    FListaProdutosBusca.Items.Clear;
    Exit;
  end;

  ChavePesquisa := UpperCase(Filtro) + '|' + UpperCase(Codebar);
  if FCarregandoListaProdutos then
    Exit;

  if (Codebar <> '') and SameText(FUltimaPesquisaProdutos, ChavePesquisa) then
    Exit;

  FCarregandoListaProdutos := True;
  FUltimaPesquisaProdutos := ChavePesquisa;

  TLoading.Show(frmPrincipal, 'Carregando...');
  TThread.CreateAnonymousThread(
    procedure
    var
      DM: TDMRest;
      Params: TStringList;
      Rows: TObjectList<TProdutoBuscaLinha>;
      FCod, FNome, FBarra, FImg, FEst, FRes, FMin, FMax: TField;
      LErro: string;

      procedure AddCurrentRows;
      var
        Linha: TProdutoBuscaLinha;
        SBase: string;
      begin
        DM.FDMemTable.First;
        while not DM.FDMemTable.Eof do
        begin
          FCod := DM.FDMemTable.FindField('codProduto');

          FNome := DM.FDMemTable.FindField('nomProduto');
          FBarra := DM.FDMemTable.FindField('codigoBarra');

          FImg := FindImageField(DM.FDMemTable);

          Linha := TProdutoBuscaLinha.Create;
          Linha.Cod := IfThen(FCod <> nil, FCod.AsString, '');
          Linha.Nome := IfThen(FNome <> nil, FNome.AsString, '');
          Linha.Barra := IfThen(FBarra <> nil, FBarra.AsString, '');

          FEst := DM.FDMemTable.FindField('qtdEstoque');
          FRes := DM.FDMemTable.FindField('qtdReservado');
          FMin := DM.FDMemTable.FindField('qtdEstoqueMin');
          FMax := DM.FDMemTable.FindField('qtdEstoqueMax');

          if FEst <> nil then
            Linha.Estoque := IfThen((FEst <> nil) and (Trim(FEst.AsString) <> ''), FEst.AsString, '0');

          if Fres <> nil then
            Linha.Reservado := IfThen((FRes <> nil) and (Trim(FRes.AsString) <> ''), FRes.AsString, '0');

          if Fmin <> nil then
            Linha.EstoqueMin := IfThen((FMin <> nil) and (Trim(FMin.AsString) <> ''), FMin.AsString, '0');

          if FMax <> nil then
            Linha.EstoqueMax := IfThen((FMax <> nil) and (Trim(FMax.AsString) <> ''), FMax.AsString, '0');

          SetLength(Linha.ImgBytes, 0);

          if (FImg <> nil) and (not FImg.IsNull) then
          begin
            if FImg is TBlobField then
              Linha.ImgBytes := TBlobField(FImg).AsBytes
            else
            begin
              SBase := CleanBase64(FImg.AsString);
              try
                Linha.ImgBytes := TNetEncoding.Base64.DecodeStringToBytes(SBase);
              except
                SetLength(Linha.ImgBytes, 0);
              end;
            end;

            if (Length(Linha.ImgBytes) > 0) and (not IsImageBytes(Linha.ImgBytes)) then
            begin
              SBase := CleanBase64(TEncoding.ASCII.GetString(Linha.ImgBytes));
              try
                Linha.ImgBytes := TNetEncoding.Base64.DecodeStringToBytes(SBase);
              except
                SetLength(Linha.ImgBytes, 0);
              end;
            end;

            if not IsImageBytes(Linha.ImgBytes) then
              SetLength(Linha.ImgBytes, 0);
          end;

          {
          if (FImg <> nil) and (not FImg.IsNull) then
          begin
            LStream := TMemoryStream.Create;
            LBmp := TBitmap.Create;
            try
              if FImg is TBlobField then
                TBlobField(FImg).SaveToStream(LStream)
              else
                LStream.Size := 0;
              LStream.Position := 0;
              try
                LBmp.LoadFromStream(LStream);
                LImgObj := Item.Objects.FindObjectT<TListItemImage>('image');
                if LImgObj <> nil then
                begin
                  LImgObj.Bitmap.Assign(LBmp);
                  LImgObj.OwnsBitmap := True;
                end
                else
                  Item.Bitmap.Assign(LBmp);
              except
                // ignore imagem inválida
              end;
            finally
              LBmp.Free;
              LStream.Free;
            end;
          end;
          }

          Rows.Add(Linha);
          DM.FDMemTable.Next;
        end;
      end;
    begin
      DM := TDMRest.Create(nil);
      Params := TStringList.Create;
      Rows := TObjectList<TProdutoBuscaLinha>.Create(True);
      LErro := '';
      try
        try
          if Codebar <> '' then
            Params.Add('codebar:' + Codebar)
          else
            Params.Add('desc:' + Filtro);

          DM.Execute('produtoslista', 'application/json', Params);

          if Assigned(DM.FDMemTable) and DM.FDMemTable.Active and (not DM.FDMemTable.IsEmpty) then
            AddCurrentRows;

          if (Rows.Count = 0) and (Codebar = '') then
          begin
            Params.Clear;
            Params.Add('codebar:' + Filtro);
            DM.Execute('codigobarra', 'application/json', Params);
            if Assigned(DM.FDMemTable) and DM.FDMemTable.Active and (not DM.FDMemTable.IsEmpty) then
              AddCurrentRows;
          end;
        except
          on E: Exception do
            LErro := E.Message;
        end;

        TMainThreadCall.Synchronize(
          procedure
          var
            I: Integer;
            Item: TListViewItem;
            Linha: TProdutoBuscaLinha;
            LImgObj: TListItemImage;
            LStream: TMemoryStream;
            LBmp: TBitmap;
            LOpaque: TBitmap;
            LSrc, LDst: TRectF;
          begin
            if csDestroying in ComponentState then
              Exit;

            if LErro <> '' then
              TDialogService.ShowMessage('Falha ao listar produtos: ' + LErro);

            if not Assigned(FListaProdutosBusca) then
              Exit;

            FListaProdutosBusca.BeginUpdate;
            try
              FListaProdutosBusca.Items.Clear;
              for I := 0 to Rows.Count - 1 do
              begin
                Linha := Rows[I];

                Item := FListaProdutosBusca.Items.Add;
                if Trim(Linha.Cod) <> '' then
                  Item.Text := Linha.Cod + ' - ' + Linha.Nome
                else
                  Item.Text := Linha.Nome;

                Item.Detail := 'Est: ' + Linha.Estoque + '  Res: ' + Linha.Reservado +
                  '  Min: ' + Linha.EstoqueMin + '  Max: ' + Linha.EstoqueMax;

                SetListaItemString(Item, 'CodProduto', Linha.Cod);
                SetListaItemString(Item, 'Codebar', Linha.Barra);

                if Length(Linha.ImgBytes) > 0 then
                begin
                  LStream := TMemoryStream.Create;
                  LBmp := TBitmap.Create;
                  try
                    LStream.WriteBuffer(Linha.ImgBytes, Length(Linha.ImgBytes));
                    LStream.Position := 0;
                    try
                      LBmp.LoadFromStream(LStream);

                      LOpaque := TBitmap.Create;
                      try
                        LOpaque.SetSize(LBmp.Width, LBmp.Height);
                        if LOpaque.Canvas.BeginScene then
                        try
                          LOpaque.Canvas.Clear(TAlphaColorRec.White);
                          LSrc := RectF(0, 0, LBmp.Width, LBmp.Height);
                          LDst := RectF(0, 0, LOpaque.Width, LOpaque.Height);
                          LOpaque.Canvas.DrawBitmap(LBmp, LSrc, LDst, 1, True);
                          ForceOpaqueBitmap(LOpaque);
                        finally
                          LOpaque.Canvas.EndScene;
                        end;
                        Item.Bitmap.Assign(LOpaque);
                      finally
                        LOpaque.Free;
                      end;
                    except
                      if Assigned(FImgProdutoDefault) then
                        Item.Bitmap.Assign(FImgProdutoDefault)
                      else
                        Item.Bitmap.Clear(0);
                    end;
                  finally
                    LBmp.Free;
                    LStream.Free;
                  end;
                end
                else
                begin
                  if Assigned(FImgProdutoDefault) then
                    Item.Bitmap.Assign(FImgProdutoDefault)
                  else
                    Item.Bitmap.Clear(0);
                end;

                lvProdutosBuscaUpdateObjects(FListaProdutosBusca, Item);
              end;
            finally
              FListaProdutosBusca.EndUpdate;
              TLoading.Hide;
            end;
          end);
      finally
        FCarregandoListaProdutos := False;
        Rows.Free;
        Params.Free;
        DM.Free;
      end;
    end).Start;
end;

procedure TfrmPrincipal.lvProdutosBuscaItemClick(const Sender: TObject; const AItem: TListViewItem);
var
  Cod, Codebar: string;
begin
  if AItem = nil then
    Exit;

  Cod := Trim(GetListaItemString(AItem, 'CodProduto'));
  Codebar := Trim(GetListaItemString(AItem, 'Codebar'));
  if (Cod <> '') or (Codebar <> '') then
    AbrirDetalheProdutoPorCodigo(Cod, Codebar);
end;

procedure TfrmPrincipal.lvProdutosBuscaUpdateObjects(const Sender: TObject; const AItem: TListViewItem);
var
  LImgObj: TListItemImage;
begin
  if AItem = nil then
    Exit;

  LImgObj := AItem.Objects.FindObjectT<TListItemImage>('image');
  if LImgObj = nil then
    LImgObj := AItem.Objects.FindObjectT<TListItemImage>('Image');
  if LImgObj = nil then
    LImgObj := AItem.Objects.FindObjectT<TListItemImage>('ImgProduto');

  if LImgObj <> nil then
  begin
    if LImgObj.Bitmap = nil then
    begin
      LImgObj.Bitmap := TBitmap.Create;
      LImgObj.OwnsBitmap := True;
    end;

    if (AItem.Bitmap <> nil) and (not AItem.Bitmap.IsEmpty) then
      LImgObj.Bitmap.Assign(AItem.Bitmap)
    else if Assigned(FImgProdutoDefault) then
      LImgObj.Bitmap.Assign(FImgProdutoDefault)
    else
      LImgObj.Bitmap.Clear(0);
  end;
end;

procedure TfrmPrincipal.AbrirDetalheProdutoPorCodigo(const ACodigoProduto: string; const ACodebar: string);
var
  Codigo, Codebar: string;
begin
  Codigo := Trim(ACodigoProduto);
  Codebar := Trim(ACodebar);
  if (Codigo = '') and (Codebar = '') then
    Exit;

  TLoading.Show(frmPrincipal, 'Carregando...');
  TThread.CreateAnonymousThread(
    procedure
    var
      DM: TDMRest;
      Params: TStringList;
      FDesc, FUn, FEst, FRes, FMin, FMax, FPreco, FCodStr: string;
      ImgField, FCod: TField;
      VImg: TBytes;
      SBase: string;
      LErro: string;
      LEncontrou: Boolean;
    begin
      DM := TDMRest.Create(nil);
      Params := TStringList.Create;
      LErro := '';
      LEncontrou := False;
      SetLength(VImg, 0);
      try
        try
          if Codebar <> '' then
          begin
            Params.Add('codebar:' + Codebar);
            DM.Execute('codigobarra', 'application/json', Params);
          end
          else
          begin
            Params.Add('desc:' + Codigo);
            DM.Execute('produtoslista', 'application/json', Params);
          end;

          if Assigned(DM.FDMemTable) and DM.FDMemTable.Active and (not DM.FDMemTable.IsEmpty) then
          begin
            DM.FDMemTable.First;
            if Codigo <> '' then
            begin
              while not DM.FDMemTable.Eof do
              begin
                FCod := DM.FDMemTable.FindField('codProduto');
                if FCod = nil then FCod := DM.FDMemTable.FindField('cod_produto');
                if (FCod <> nil) and SameText(Trim(FCod.AsString), Codigo) then
                  Break;
                DM.FDMemTable.Next;
              end;
              if DM.FDMemTable.Eof then
                DM.FDMemTable.First;
            end;

            FCod := DM.FDMemTable.FindField('codProduto');
            if FCod = nil then FCod := DM.FDMemTable.FindField('cod_produto');
            FCodStr := IfThen(FCod <> nil, FCod.AsString, Codigo);

            if DM.FDMemTable.FindField('nomProduto') <> nil then
              FDesc := DM.FDMemTable.FindField('nomProduto').AsString
            else if DM.FDMemTable.FindField('nom_produto') <> nil then
              FDesc := DM.FDMemTable.FindField('nom_produto').AsString
            else if DM.FDMemTable.FindField('produto') <> nil then
              FDesc := DM.FDMemTable.FindField('produto').AsString
            else
              FDesc := '';

            if DM.FDMemTable.FindField('unidade') <> nil then
              FUn := DM.FDMemTable.FindField('unidade').AsString
            else
              FUn := '';

            if DM.FDMemTable.FindField('qtdEstoque') <> nil then
              FEst := DM.FDMemTable.FindField('qtdEstoque').AsString
            else if DM.FDMemTable.FindField('qtd_estoque') <> nil then
              FEst := DM.FDMemTable.FindField('qtd_estoque').AsString
            else
              FEst := '';

            if DM.FDMemTable.FindField('qtdReservado') <> nil then
              FRes := DM.FDMemTable.FindField('qtdReservado').AsString
            else if DM.FDMemTable.FindField('qtd_reservado') <> nil then
              FRes := DM.FDMemTable.FindField('qtd_reservado').AsString
            else
              FRes := '';

            if DM.FDMemTable.FindField('qtdEstoqueMin') <> nil then
              FMin := DM.FDMemTable.FindField('qtdEstoqueMin').AsString
            else
              FMin := '';

            if DM.FDMemTable.FindField('qtdEstoqueMax') <> nil then
              FMax := DM.FDMemTable.FindField('qtdEstoqueMax').AsString
            else
              FMax := '';


            if DM.FDMemTable.FindField('precoVenda') <> nil then
              FPreco := FormatFloat('R$ #,###,##0.00', DM.FDMemTable.FindField('precoVenda').AsFloat)
            else if DM.FDMemTable.FindField('preco_venda') <> nil then
              FPreco := FormatFloat('R$ #,###,##0.00', DM.FDMemTable.FindField('preco_venda').AsFloat)
            else
              FPreco := '';

            ImgField := FindImageField(DM.FDMemTable);
            if (ImgField <> nil) and (not ImgField.IsNull) then
            begin
              if ImgField is TBlobField then
              begin
                VImg := TBlobField(ImgField).AsBytes;
                if (Length(VImg) > 0) and (not IsImageBytes(VImg)) then
                begin
                  SBase := CleanBase64(TEncoding.ASCII.GetString(VImg));
                  try
                    VImg := TNetEncoding.Base64.DecodeStringToBytes(SBase);
                  except
                    SetLength(VImg, 0);
                  end;
                end;
              end
              else
              begin
                SBase := CleanBase64(ImgField.AsString);
                try
                  VImg := TNetEncoding.Base64.DecodeStringToBytes(SBase);
                except
                  SetLength(VImg, 0);
                end;
              end;
            end;

            LEncontrou := True;
          end;
        except
          on E: Exception do
            LErro := E.Message;
        end;

        TMainThreadCall.Queue(
          procedure
          begin
            try
              if csDestroying in ComponentState then
                Exit;

              if LErro <> '' then
              begin
                TDialogService.ShowMessage('Falha ao consultar detalhe do produto: ' + LErro);
                Exit;
              end;

              if not LEncontrou then
              begin
                TDialogService.ShowMessage('Produto nao encontrado.');
                Exit;
              end;

              TfrmProdutoDetalhe.Exibir(
                FCodStr,
                FDesc,
                FUn,
                FEst,
                FRes,
                FMin,
                FMax,
                FPreco,
                VImg
              );
            finally
              TLoading.Hide;
            end;
          end);
      finally
        Params.Free;
        DM.Free;
      end;
    end).Start;
end;

procedure TfrmPrincipal.LimparCampos;
begin

end;

procedure TfrmPrincipal.BuscarProdutoPorCodeBar;
var
  Codigo: string;
begin
  if not ChecarConexao then
    Exit;

  Codigo := '';
  if Assigned(edcodebarProdutos) then
    Codigo := Trim(edcodebarProdutos.Text);
  if (Codigo = '') and Assigned(edCodigoProdutos) then
    Codigo := Trim(edCodigoProdutos.Text);
  if (Codigo = '') and Assigned(edcodebar) then
    Codigo := Trim(edcodebar.Text);
  if Codigo = '' then
    Exit;

  TLoading.Show(frmPrincipal, 'Carregando...');
  TThread.CreateAnonymousThread(
    procedure
    var
      DM: TDMRest;
      SParams: TStringList;
      vImg: TBytes;
      ImgField: TField;
      sBase: string;
      LEncontrou: Boolean;
      LErro: string;
    begin
      DM := TDMRest.Create(nil);
      SParams := TStringList.Create;
      SetLength(vImg, 0);
      LEncontrou := False;
      LErro := '';
      try
        SParams.Add('codebar:' + Codigo);
        try
          DM.Execute('codigobarra', 'application/json', SParams);

          if Assigned(DM.FDMemTable) and (not DM.FDMemTable.IsEmpty) then
          begin
            ImgField := FindImageField(DM.FDMemTable);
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
            LEncontrou := True;
          end;
        except
          on E: Exception do
            LErro := E.Message;
        end;

        TMainThreadCall.Queue(
          procedure
          var
            Bs: TBytesStream;
          begin
            try
              if csDestroying in ComponentState then
                Exit;

              if LErro <> '' then
              begin
                TDialogService.ShowMessage('Falha ao buscar produto: ' + LErro);
                Exit;
              end;

              if not LEncontrou then
              begin
                LimparCampos;
                if Assigned(imgProduto) and Assigned(FImgProdutoDefault) then
                  imgProduto.Bitmap.Assign(FImgProdutoDefault);
              end
              else if Assigned(imgProduto) then
              begin
                if Length(vImg) > 0 then
                begin
                  bs := TBytesStream.Create(vImg);
                  try
                    bs.Position := 0;
                    try
                      imgProduto.Bitmap.LoadFromStream(bs);
                    except
                      if Assigned(FImgProdutoDefault) then
                        imgProduto.Bitmap.Assign(FImgProdutoDefault);
                    end;
                  finally
                    bs.Free;
                  end;
                end
                else if Assigned(FImgProdutoDefault) then
                  imgProduto.Bitmap.Assign(FImgProdutoDefault);
              end;

              if Assigned(edcodebarProdutos) then
                edcodebarProdutos.Text := '';
              if Assigned(edCodigoProdutos) then
                edCodigoProdutos.Text := '';
            finally
              TLoading.Hide;
            end;
          end);
      finally
        SParams.Free;
        DM.Free;
      end;
    end).Start;
end;
function TfrmPrincipal.GetListaItemString(const AItem: TListViewItem; const AIndex: string): string;
begin
  if (AItem = nil) or (not AItem.HasData[AIndex]) then
    Exit('');

  if AItem.Data[AIndex].IsEmpty then
    Exit('');

  Result := AItem.Data[AIndex].ToString;
end;

procedure TfrmPrincipal.ImAvisoClick(Sender: TObject);
begin
  CarregarMenu(6);
end;

procedure TfrmPrincipal.SetListaItemString(const AItem: TListViewItem; const AIndex, AValue: string);
begin
  if AItem = nil then
    Exit;

  AItem.Data[AIndex] := TValue.From<String>(AValue);
end;

procedure TfrmPrincipal.SetListItemImage(const AItem: TListViewItem; const ABase64: string);
var
  Img: TListItemImage;
  Bmp: TBitmap;
  Bytes: TBytes;
  S: string;
  Bs: TBytesStream;
begin
  if AItem = nil then
    Exit;

  Img := AItem.Objects.FindObjectT<TListItemImage>('image');
  if Img = nil then
    Img := AItem.Objects.FindObjectT<TListItemImage>('Image');
  if Img = nil then
    Img := AItem.Objects.FindObjectT<TListItemImage>('ImgProduto');
  if Img = nil then
    Img := AItem.Objects.FindObjectT<TListItemImage>('ItemImage');

  if Trim(ABase64) = '' then
  begin
    if Assigned(FImgProdutoDefault) then
    begin
      if Img <> nil then
      begin
        if Img.Bitmap = nil then
        begin
          Img.Bitmap := TBitmap.Create;
          Img.OwnsBitmap := True;
        end;
        Img.Bitmap.Assign(FImgProdutoDefault);
      end
      else
        AItem.Bitmap.Assign(FImgProdutoDefault);
    end;
    Exit;
  end;

  S := CleanBase64(ABase64);
  try
    Bytes := TNetEncoding.Base64.DecodeStringToBytes(S);
  except
    SetLength(Bytes, 0);
  end;

  if (Length(Bytes) = 0) or (not IsImageBytes(Bytes)) then
  begin
    if Assigned(FImgProdutoDefault) then
    begin
      if Img <> nil then
      begin
        if Img.Bitmap = nil then
        begin
          Img.Bitmap := TBitmap.Create;
          Img.OwnsBitmap := True;
        end;
        Img.Bitmap.Assign(FImgProdutoDefault);
      end
      else
        AItem.Bitmap.Assign(FImgProdutoDefault);
    end;
    Exit;
  end;

  Bs := TBytesStream.Create(Bytes);
  Bmp := TBitmap.Create;
  try
    Bs.Position := 0;
    try
      Bmp.LoadFromStream(Bs);
      if Img <> nil then
      begin
        if Img.Bitmap = nil then
        begin
          Img.Bitmap := TBitmap.Create;
          Img.OwnsBitmap := True;
        end;
        Img.Bitmap.Assign(Bmp);
      end
      else
        AItem.Bitmap.Assign(Bmp);
    except
      if Assigned(FImgProdutoDefault) then
      begin
        if Img <> nil then
        begin
          if Img.Bitmap = nil then
          begin
            Img.Bitmap := TBitmap.Create;
            Img.OwnsBitmap := True;
          end;
          Img.Bitmap.Assign(FImgProdutoDefault);
        end
        else
          AItem.Bitmap.Assign(FImgProdutoDefault);
      end;
    end;
  finally
    Bmp.Free;
    Bs.Free;
  end;
end;
function TfrmPrincipal.FindSelecionadoPorCod(const ACod: string): TListViewItem;
var
  I: Integer;
  ItemSel: TListViewItem;
begin
  Result := nil;
  if (Trim(ACod) = '') or (not Assigned(FListaImpressaoSelecionados)) then
    Exit;

  for I := 0 to FListaImpressaoSelecionados.Items.Count - 1 do
  begin
    if not (FListaImpressaoSelecionados.Items[I] is TListViewItem) then
      Continue;

    ItemSel := TListViewItem(FListaImpressaoSelecionados.Items[I]);
    if SameText(Trim(GetListaItemString(ItemSel, 'CodProduto')), Trim(ACod)) then
    begin
      Result := ItemSel;
      Exit;
    end;
  end;
end;

procedure TfrmPrincipal.AdicionarOuAtualizarSelecionado(const ACod, ADesc, AQtd, ACodebar, AImgBase64: string);
var
  ItemSel: TListViewItem;
  QtdLocal: string;
begin
  if (Trim(ACod) = '') or (not Assigned(FListaImpressaoSelecionados)) then
    Exit;

  ItemSel := FindSelecionadoPorCod(ACod);
  if ItemSel = nil then
    ItemSel := FListaImpressaoSelecionados.Items.Add;

  FListaImpressaoSelecionados.BeginUpdate;
  try
    ItemSel.Text := ADesc;
    QtdLocal := Trim(AQtd);
    if QtdLocal = '' then
      QtdLocal := '1';

    SetListaItemString(ItemSel, 'CodProduto', Trim(ACod));
    SetListaItemString(ItemSel, 'Qtd', QtdLocal);
    SetListaItemString(ItemSel, 'Codebar', Trim(ACodebar));
    SetListaItemString(ItemSel, 'ImgBase64', Trim(AImgBase64));
    ItemSel.Detail := QtdLocal;
  finally
    FListaImpressaoSelecionados.EndUpdate;
  end;
  FListaImpressaoSelecionados.Repaint;

  if FListaImpressaoSelecionados.ItemIndex < 0 then
    FListaImpressaoSelecionados.ItemIndex := 0;
end;

procedure TfrmPrincipal.CarregarImpressoras;
begin
  if not Assigned(FcbImpressora) then
    Exit;

  TThread.CreateAnonymousThread(
    procedure
    var
      DM: TDMRest;
      Lista: TStringList;
      ListaText: string;
      Erro: string;
    begin
      DM := TDMRest.Create(nil);
      Lista := TStringList.Create;
      ListaText := '';
      Erro := '';
      try
        DM.ListarImpressoras(Lista, Erro);
        ListaText := Lista.Text;

        TMainThreadCall.Queue(
          procedure
          var
            Temp: TStringList;
          begin
            Temp := TStringList.Create;
            try
              Temp.Text := ListaText;

              if csDestroying in ComponentState then
                Exit;

              if Temp.Count > 0 then
              begin
                FcbImpressora.Items.BeginUpdate;
                try
                  FcbImpressora.Items.Assign(Temp);
                finally
                  FcbImpressora.Items.EndUpdate;
                end;
                if (FcbImpressora.Items.Count > 0) and (FcbImpressora.ItemIndex < 0) then
                  FcbImpressora.ItemIndex := 0;
              end
              else if Erro <> '' then
                TDialogService.ShowMessage(Erro);
            finally
              Temp.Free;
            end;
          end);
      finally
        Lista.Free;
        DM.Free;
      end;
    end).Start;
end;

procedure TfrmPrincipal.CarregarListaImpressao(const AFiltroDescricaoOuCodigo, ACodebar: string);
var
  Filtro: string;
  Codebar: string;
  CodigoNum: Integer;
begin
  if not ChecarConexao then
    Exit;

  Filtro := Trim(AFiltroDescricaoOuCodigo);
  Codebar := Trim(ACodebar);
  if (Filtro = '') and (Codebar = '') then
  begin
    if Assigned(FListaImpressao) then
      FListaImpressao.Items.Clear;
    Exit;
  end;

  CodigoNum := StrToIntDef(Filtro, 0);

  TLoading.Show(frmPrincipal, 'Carregando...');
  TThread.CreateAnonymousThread(
    procedure
    var
      DM: TDMRest;
      SParams: TStringList;
      Rows: TStringList;
      RowsText: string;
      FNome, FCod, FBarra, FImg: TField;
      LErro: string;
    begin
      DM := TDMRest.Create(nil);
      SParams := TStringList.Create;
      Rows := TStringList.Create;
      RowsText := '';
      LErro := '';
      try
        try
          if (CodigoNum > 0) and (Codebar = '') then
          begin
            SParams.Add('id:' + IntToStr(CodigoNum));
            DM.Execute('produto', 'application/json', SParams);
          end
          else
          begin
            SParams.Add('desc:' + Filtro);
            SParams.Add('codebar:' + Codebar);
            DM.Execute('produtoslista', 'application/json', SParams);
          end;

          if Assigned(DM.FDMemTable) and DM.FDMemTable.Active and (not DM.FDMemTable.IsEmpty) then
          begin
            DM.FDMemTable.First;
            while not DM.FDMemTable.Eof do
            begin
              FNome := DM.FDMemTable.FindField('nomProduto');
              if FNome = nil then FNome := DM.FDMemTable.FindField('nom_produto');
              if FNome = nil then FNome := DM.FDMemTable.FindField('produto');

              FCod := DM.FDMemTable.FindField('codProduto');
              if FCod = nil then FCod := DM.FDMemTable.FindField('cod_produto');

              FBarra := DM.FDMemTable.FindField('codigoBarra');
              if FBarra = nil then FBarra := DM.FDMemTable.FindField('codigo_barra');

              FImg := FindImageField(DM.FDMemTable);

              Rows.Add(
                IfThen(FCod <> nil, FCod.AsString, '') + #1 +
                IfThen(FNome <> nil, FNome.AsString, '') + #1 +
                IfThen(FBarra <> nil, FBarra.AsString, '') + #1 +
                ImageFieldToBase64(FImg)
              );

              DM.FDMemTable.Next;
            end;
          end;
        except
          on E: Exception do
            LErro := E.Message;
        end;

        RowsText := Rows.Text;

        TMainThreadCall.Queue(
          procedure
          var
            I: Integer;
            Parts: TArray<string>;
            Item: TListViewItem;
            TempRows: TStringList;
          begin
            TempRows := TStringList.Create;
            try
              TempRows.Text := RowsText;

              if csDestroying in ComponentState then
                Exit;

              if LErro <> '' then
                TDialogService.ShowMessage('Falha ao carregar impressao: ' + LErro);

              if Assigned(FListaImpressao) then
              begin
                FListaImpressao.BeginUpdate;
                try
                  FListaImpressao.Items.Clear;
                  for I := 0 to TempRows.Count - 1 do
                  begin
                    Parts := SplitString(TempRows[I], #1);
                    if Length(Parts) < 4 then
                      Continue;

                    Item := FListaImpressao.Items.Add;
                    Item.Text := Parts[1];
                    SetListaItemString(Item, 'Codebar', Parts[2]);
                    SetListaItemString(Item, 'CodProduto', Parts[0]);
                    SetListaItemString(Item, 'Qtd', '1');
                    SetListaItemString(Item, 'ImgBase64', Parts[3]);
                    Item.Detail := 'Cod: ' + Parts[0] + '  Qtd: 1';
                  end;
                finally
                  FListaImpressao.EndUpdate;
                end;
              end;
            finally
              TempRows.Free;
              TLoading.Hide;
            end;
          end);
      finally
        Rows.Free;
        SParams.Free;
        DM.Free;
      end;
    end).Start;
end;
procedure TfrmPrincipal.edCodeBarImpressaoChange(Sender: TObject);
begin
  if FBloquearPesquisaImpressao then
    Exit;
  if Sender is TEdit then
  begin
    if Length(Trim(TEdit(Sender).Text)) = 13 then
      CarregarListaImpressao('', TEdit(Sender).Text);
  end;
end;

procedure TfrmPrincipal.imgPesqImpressaoClick(Sender: TObject);
begin
  if Assigned(FEdCodigoImpressao) then
    CarregarListaImpressao(FEdCodigoImpressao.Text, '');
end;

procedure TfrmPrincipal.CameraPermissionRequestResult(Sender: TObject;
  const APermissions: TClassicStringDynArray;
  const AGrantResults: TClassicPermissionStatusDynArray);
begin
  if (Length(AGrantResults) = 1) and
    (AGrantResults[0] = TPermissionStatus.Granted) then
  begin
    try
      fFrameTake := 0;
      fScanAttempts := 0;
      fScanInProgress := False;

      if Assigned(fScanBitmap) then
        FreeAndNil(fScanBitmap);

      CameraComponent.Active := False;
      CameraComponent.Kind := FMX.Media.TCameraKind.BackCamera;
      CameraComponent.Quality := FMX.Media.TVideoCaptureQuality.MediumQuality;

      try
        CameraComponent.FocusMode := FMX.Media.TFocusMode.ContinuousAutoFocus;
      except
      end;

      try
        CameraComponent.Active := True;
      except
        CameraComponent.Active := False;
        CameraComponent.Quality := FMX.Media.TVideoCaptureQuality.LowQuality;
        CameraComponent.Active := True;
      end;
    except
      on E: Exception do
      begin
        fScanInProgress := False;
        if Assigned(img) then
          img.Visible := False;
        TDialogService.ShowMessage('Nao foi possivel iniciar a camera: ' + E.Message);
      end;
    end;
  end
  else
    TDialogService.ShowMessage
      ('E requerido a permissao para acessar a camera.')

end;

procedure TfrmPrincipal.CarregarMenu(Menu:Integer);
begin
  rProdutos.Opacity := 0.4;
  rIventario.Opacity := 0.4;
  rEntradas.Opacity := 0.4;
  rImpressao.Opacity := 0.4;
  rSaidas.Opacity := 0.4;
  rAvisoEstoque.Opacity := 0.4;
  case menu of
     1 : begin
       rProdutos.Opacity := 1;
       lbMenu.Text := lbProdutos.Text;
       imgMenu.Bitmap := ImProdutos.Bitmap;
       tcMenu.ActiveTab := tbProdutos;

       ConfigurarBuscaProdutos;
       AtualizarBoundsBuscaProdutos;
       if Assigned(FListaProdutosBusca) then
       begin
         FListaProdutosBusca.Visible := True;
         FListaProdutosBusca.BringToFront;
       end;
       if Assigned(VertScrollBox1) then
         VertScrollBox1.Visible := False;
       if Assigned(imgProduto) then
         imgProduto.Visible := False;
     end;
     2 : begin
       rIventario.Opacity := 1;
       lbMenu.Text := lbIventario.Text;
       imgMenu.Bitmap := ImInventario.Bitmap;
       tcMenu.ActiveTab := tbInventario;
     end;
     3 : begin
       rEntradas.Opacity := 1;
       lbMenu.Text := lbEntradas.Text;
       imgMenu.Bitmap := ImEntradas.Bitmap;
       tcMenu.ActiveTab := tbEntrada;
     end;
     4 : begin
       rSaidas.Opacity := 1;
       lbMenu.Text := lbSaidas.Text;
       imgMenu.Bitmap := ImSaidas.Bitmap;
       tcMenu.ActiveTab := tbSaida;
     end;
     5 : begin
       rImpressao.Opacity := 1;
       lbMenu.Text := lbImpressao.Text;
       imgMenu.Bitmap := imImpressao.Bitmap;
       tcMenu.ActiveTab := tbImpressao;
       CarregarImpressoras;
     end;
     6 : begin
       rAvisoEstoque.Opacity := 1;
       lbMenu.Text := 'Aviso Est. Mínimo';
       imgMenu.Bitmap := ImAviso.Bitmap;
       tcMenu.ActiveTab := tbAvisoEstoque;
       AtualizarListaAvisoEstoqueApi;
     end;

  end;


end;

procedure TfrmPrincipal.edcodebarInventarioChange(Sender: TObject);
begin
 if length(edcodebarInventario.Text) = 13 then
 begin
   CarregarListaInventario;
 end;
end;

procedure TfrmPrincipal.edcodebarProdutosChange(Sender: TObject);
begin
  if not Assigned(edcodebarProdutos) then
    Exit;

  if Length(Trim(edcodebarProdutos.Text)) = 13 then
    CarregarListaProdutos('', Trim(edcodebarProdutos.Text));
end;

procedure TfrmPrincipal.ExplainReason(Sender: TObject;
  const APermissions: TClassicStringDynArray; const APostRationaleProc: TProc);
begin
  TDialogService.ShowMessage('O aplicativo necessita acessar a camera para escanear o codigo de barras...');
  if Assigned(APostRationaleProc) then
    APostRationaleProc;
end;
function TfrmPrincipal.AppEvent(AAppEvent: TApplicationEvent;
AContext: TObject): Boolean;
begin
  case AAppEvent of
    TApplicationEvent.BecameActive:
      begin
        VerificarAlertaEstoque(True);
      end;
    TApplicationEvent.WillBecomeInactive, TApplicationEvent.EnteredBackground,
      TApplicationEvent.WillTerminate:
      CameraComponent.Active := False;
  end;
  Result := True;
end;

function TfrmPrincipal.EnviarNotificacaoAlertaEstoque(const AMensagem: string): Boolean;
var
  Notificacao: TNotification;
  Corpo: string;
begin
  Result := False;
  if not Assigned(FNotificationCenter) then
    Exit;
{$IFDEF ANDROID}
  if not FPermissaoNotificacaoConcedida then
    Exit;
{$ENDIF}

  Corpo := Trim(AMensagem);
  if Corpo = '' then
    Exit;

  if Length(Corpo) > 240 then
    Corpo := Copy(Corpo, 1, 240) + '...';

  Notificacao := FNotificationCenter.CreateNotification;
  try
    Notificacao.Name := 'alerta_estoque_minimo';
    Notificacao.Title := 'Estoque abaixo do minimo';
    Notificacao.AlertBody := Corpo;
    Notificacao.EnableSound := True;
    Notificacao.Number := 1;
    Notificacao.FireDate := Now + EncodeTime(0, 0, 1, 0);
    FNotificationCenter.PresentNotification(Notificacao);
    Result := True;
  finally
    Notificacao.Free;
  end;
end;

procedure TfrmPrincipal.AtualizarAvisoEstoqueAsync(const ANotificar: Boolean);
begin
  if FAtualizandoAvisoEstoque then
    Exit;

  FAtualizandoAvisoEstoque := True;
  TLoading.Show(frmPrincipal, 'Carregando...');
  Application.ProcessMessages;

  TThread.CreateAnonymousThread(
    procedure
    var
      DM: TDMRest;
      Linhas: TStringList;
      Erro, Msg: string;
      FTitulo, FDet, FImg, FEst, FMin: TField;
      Detalhe: string;
      Parts: TStringList;
      Item: TListViewItem;
      I: Integer;
    begin
      Linhas := TStringList.Create;
      Parts := TStringList.Create;
      DM := TDMRest.Create(nil);
      try
        if DM.ObterAlertaEstoqueMinimoLista(Erro) and Assigned(DM.FDMemTable) and DM.FDMemTable.Active then
        begin
          DM.FDMemTable.First;
          while not DM.FDMemTable.Eof do
          begin
            FTitulo := DM.FDMemTable.FindField('nomproduto');
            if FTitulo = nil then FTitulo := DM.FDMemTable.FindField('nom_produto');

            FDet := DM.FDMemTable.FindField('codproduto');
            if FDet = nil then FDet := DM.FDMemTable.FindField('cod_produto');

            FEst := DM.FDMemTable.FindField('qtd_estoque');
            if FEst = nil then FEst := DM.FDMemTable.FindField('qtdestoque');

            FMin := DM.FDMemTable.FindField('qtd_estoque_min');
            if FMin = nil then FMin := DM.FDMemTable.FindField('qtdestoquemin');

            FImg := FindImageField(DM.FDMemTable);

            Detalhe := IfThen(FDet <> nil, 'Cod: ' + FDet.AsString, '');
            if (FEst <> nil) or (FMin <> nil) then
              Detalhe := Detalhe + IfThen(Detalhe <> '', '  |  ', '') +
                'Est: ' + IfThen(FEst <> nil, FEst.AsString, '0') +
                '  |  Mín: ' + IfThen(FMin <> nil, FMin.AsString, '0');

            Linhas.Add(
              IfThen(FTitulo <> nil, FTitulo.AsString, '') + #1 +
              Detalhe + #1 +
              ImageFieldToBase64(FImg)
            );

            DM.FDMemTable.Next;
          end;
        end;

        if ANotificar then
          DM.ObterAlertaEstoqueMinimo(Msg, Erro)
        else
          Msg := '';

        TMainThreadCall.Synchronize(
          procedure
          begin
            try
              if Assigned(lvAvisoEstoque) then
              begin
                lvAvisoEstoque.BeginUpdate;
                try
                  lvAvisoEstoque.Items.Clear;
                  I := 0;
                  while I < Linhas.Count do
                  begin
                    Parts.Clear;
                    Parts.Delimiter := #1;
                    Parts.StrictDelimiter := True;
                    Parts.DelimitedText := Linhas[I];

                    Item := lvAvisoEstoque.Items.Add;
                    if Parts.Count > 0 then Item.Text := Parts[0] else Item.Text := '';
                    if Parts.Count > 1 then Item.Detail := Parts[1] else Item.Detail := '';
                    if Parts.Count > 2 then SetListaItemString(Item, 'ImgBase64', Parts[2])
                    else SetListaItemString(Item, 'ImgBase64', '');
                    Inc(I);
                  end;
                finally
                  lvAvisoEstoque.EndUpdate;
                end;
              end;

              if ANotificar then
              begin
                Msg := Trim(Msg);
                if Msg = '' then
                  FUltimoAlertaEstoque := ''
                else if Msg <> FUltimoAlertaEstoque then
                begin
                  if EnviarNotificacaoAlertaEstoque(Msg) then
                    FUltimoAlertaEstoque := Msg;
                end;
              end;
            finally
              TLoading.Hide;
              FAtualizandoAvisoEstoque := False;
            end;
          end);
      except
        on E: Exception do
          TMainThreadCall.Synchronize(
          procedure
          begin
            TLoading.Hide;
            FAtualizandoAvisoEstoque := False;
          end);
      end;

      DM.Free;
      Parts.Free;
      Linhas.Free;
    end).Start;
end;

procedure TfrmPrincipal.NotificacaoPermissionRequestResult(Sender: TObject;
  const APermissions: TClassicStringDynArray;
  const AGrantResults: TClassicPermissionStatusDynArray);
begin
{$IFDEF ANDROID}
  if TJBuild_VERSION.JavaClass.SDK_INT >= 33 then
  begin
    if Length(AGrantResults) > 0 then
      FPermissaoNotificacaoConcedida := (AGrantResults[0] = TPermissionStatus.Granted)
    else
      FPermissaoNotificacaoConcedida := False;
  end
  else
    FPermissaoNotificacaoConcedida := True;
{$ELSE}
  FPermissaoNotificacaoConcedida := True;
{$ENDIF}

  VerificarAlertaEstoque(True);
end;

procedure TfrmPrincipal.AtualizarListaAvisoEstoqueApi;
begin
  AtualizarAvisoEstoqueAsync(False);
end;

procedure TfrmPrincipal.VerificarAlertaEstoque(const ANotificar: Boolean = True);
begin
  AtualizarAvisoEstoqueAsync(ANotificar);
end;

procedure TfrmPrincipal.TimerAlertaEstoqueTimer(Sender: TObject);
begin
  VerificarAlertaEstoque(True);
end;

procedure TfrmPrincipal.FormCreate(Sender: TObject);
var
  AppEventSvc: IFMXApplicationEventService;
  DefaultImgPath: string;
begin
  if TPlatformServices.Current.SupportsPlatformService
    (IFMXApplicationEventService, IInterface(AppEventSvc)) then
  begin
    AppEventSvc.SetApplicationEventHandler(AppEvent);
  end;

  fFrameTake := 0;
  fScanAttempts := 0;
  fScanBitmap := nil;
  FPermissaoNotificacaoConcedida := True;

  if (FImgProdutoDefault = nil) and Assigned(imgProduto) then
  begin
    FImgProdutoDefault := TBitmap.Create;
    FImgProdutoDefault.Assign(imgProduto.Bitmap);

    DefaultImgPath := ExtractFilePath(ParamStr(0)) + 'sem imagen.png';
    if FileExists(DefaultImgPath) then
    begin
      try
        FImgProdutoDefault.LoadFromFile(DefaultImgPath);
      except
      end;
    end;
  end;

  if FDMemTableInv = nil then
    FDMemTableInv := TFDMemTable.Create(Self);
  if FDMemTableEnt = nil then
    FDMemTableEnt := TFDMemTable.Create(Self);

  if FImgExcluir = nil then
  begin
    FImgExcluir := TBitmap.Create(24, 24);
    FImgExcluir.Clear(0);
    FImgExcluir.Canvas.BeginScene;
    try
      FImgExcluir.Canvas.Stroke.Color := TAlphaColors.Red;
      FImgExcluir.Canvas.Stroke.Thickness := 2;
      FImgExcluir.Canvas.DrawLine(PointF(4, 4), PointF(20, 20), 1);
      FImgExcluir.Canvas.DrawLine(PointF(20, 4), PointF(4, 20), 1);
    finally
      FImgExcluir.Canvas.EndScene;
    end;
  end;

{$IFDEF ANDROID}
  fPermissionCamera := JStringToString(TJManifest_permission.JavaClass.CAMERA);
  if TJBuild_VERSION.JavaClass.SDK_INT >= 33 then
  begin
    fPermissionNotificacao := 'android.permission.POST_NOTIFICATIONS';
    PermissionsService.RequestPermissions([fPermissionNotificacao],
      NotificacaoPermissionRequestResult, ExplainReason);
  end
  else
    FPermissaoNotificacaoConcedida := True;
{$ENDIF}
  if Assigned(CameraComponent) then
  begin
    CameraComponent.Active := False;
    CameraComponent.OnSampleBufferReady := CameraComponentSampleBufferReady;
  end;

  FEdCodebarImpressao := FindComponent('edcodebarImpressao') as TEdit;
  FEdCodigoImpressao := FindComponent('edCodigoImpressao') as TEdit;
  FImScannerImpressao := FindComponent('imScannerImpressao') as TImage;
  FImgPesqImpressao := FindComponent('imgPesqImpressao') as TImage;
  FImgCameraImpressao := FindComponent('imgCameraImpressao') as TImage;
  FListaImpressao := FindComponent('lvImpressao') as TListView;
  FListaImpressaoSelecionados := FindComponent('lvSelecionadosImpressao') as TListView;
  FcbImpressora := FindComponent('cbImpressora') as TComboBox;
  FBtnAplicarQtd := FindComponent('btnAplicarQtd') as TButton;

  if Assigned(FEdCodebarImpressao) then
    FEdCodebarImpressao.OnChange := edCodeBarImpressaoChange;

  if Assigned(FImgPesqImpressao) then
    FImgPesqImpressao.OnClick := imgPesqImpressaoClick;

  if Assigned(FImScannerImpressao) then
    FImScannerImpressao.OnClick := imScannerImpressaoClick;

  if Assigned(FListaImpressao) then
    FListaImpressao.OnItemClick := lvImpressaoItemClick;
  if Assigned(FListaImpressaoSelecionados) then
    FListaImpressaoSelecionados.OnItemClick := lvSelecionadosItemClick;
  if Assigned(FListaImpressaoSelecionados) then
    FListaImpressaoSelecionados.OnMouseDown := lvSelecionadosMouseDown;

  if Assigned(FListaImpressao) then
    FListaImpressao.OnUpdateObjects := lvImpressaoUpdateObjects;
  if Assigned(FListaImpressaoSelecionados) then
    FListaImpressaoSelecionados.OnUpdateObjects := lvSelecionadosUpdateObjects;
  if Assigned(lvAvisoEstoque) then
    lvAvisoEstoque.OnUpdateObjects := lvAvisoEstoqueUpdateObjects;

  if Assigned(FBtnAplicarQtd) then
    FBtnAplicarQtd.OnClick := btnAplicarQtdClick;

  //ConfigurarBuscaProdutos;
  Self.OnResize := FormResize;

  if FNotificationCenter = nil then
    FNotificationCenter := TNotificationCenter.Create(Self);

  if FTimerAlertaEstoque = nil then
  begin
    FTimerAlertaEstoque := TTimer.Create(Self);
    FTimerAlertaEstoque.Enabled := False;
    FTimerAlertaEstoque.Interval := 600000; // 10 minutos
    FTimerAlertaEstoque.OnTimer := TimerAlertaEstoqueTimer;
    FTimerAlertaEstoque.Enabled := True;
  end;
end;

procedure TfrmPrincipal.FormDestroy(Sender: TObject);
begin
  if Assigned(CameraComponent) then
    CameraComponent.Active := False;

  if Assigned(FTimerAlertaEstoque) then
    FTimerAlertaEstoque.Enabled := False;
  FreeAndNil(FNotificationCenter);
  FreeAndNil(FImgProdutoDefault);
  FreeAndNil(FImgExcluir);
  FreeAndNil(fScanBitmap);
end;
procedure TfrmPrincipal.FormShow(Sender: TObject);
begin
  ApplySafeArea(Self);
  ApplyLargeScreenScale;
  ConfigurarBuscaProdutos;
  AtualizarBoundsBuscaProdutos;
  if Assigned(FListaProdutosBusca) then
  begin
    FListaProdutosBusca.Visible := True;
    FListaProdutosBusca.BringToFront;
  end;
  if Assigned(VertScrollBox1) then
    VertScrollBox1.Visible := False;
  if Assigned(imgProduto) then
    imgProduto.Visible := False;

  edDtIniInv.Date  := now - 30;
  edDtFimInv.Date  := now;
  CarregarMenu(1);
  VerificarAlertaEstoque(True);
end;

procedure TfrmPrincipal.FormResize(Sender: TObject);
begin
  ApplySafeArea(Self);
  AtualizarBoundsBuscaProdutos;
end;

procedure TfrmPrincipal.ApplyLargeScreenScale;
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
    else if C is TEdit then
      TEdit(C).Height := TEdit(C).Height * Scale
    else if C is TButton then
      TButton(C).Height := TButton(C).Height * Scale
    else if C is TListView then
      ; // ItemHeight is protected in Athens
  end;

  FScaledLargeScreen := True;
end;

procedure TfrmPrincipal.imScannerInventarioClick(Sender: TObject);
begin
  img := imgCameraInventario;
  edcodebar := edcodebarInventario;

  if (img = nil) or (edcodebar = nil) then
    Exit;

  img.Visible := true;
  img.BringToFront;
  PermissionsService.RequestPermissions([fPermissionCamera],
    CameraPermissionRequestResult, ExplainReason);
end;

procedure TfrmPrincipal.imgPesqEntradaClick(Sender: TObject);
begin
  CarregarListaEntrada;
end;

procedure TfrmPrincipal.imgPesqInventarioClick(Sender: TObject);
begin
  CarregarListaInventario;
end;

procedure TfrmPrincipal.imgProdutosDetClick(Sender: TObject);
var
  Filtro: string;
  Codebar: string;
begin
  Filtro := '';
  Codebar := '';

  if Assigned(edCodigoProdutos) then
    Filtro := Trim(edCodigoProdutos.Text);

  if Assigned(edcodebarProdutos) then
    Codebar := Trim(edcodebarProdutos.Text);

  if (Filtro <> '') or (Codebar <> '') then
    CarregarListaProdutos(Filtro, Codebar);
end;

procedure TfrmPrincipal.imSairClick(Sender: TObject);
begin
  SairdoSistema;
end;

procedure TfrmPrincipal.imScannerImpressaoClick(Sender: TObject);
begin
  img := FImgCameraImpressao;
  edcodebar := FEdCodebarImpressao;

  if (img = nil) or (edcodebar = nil) then
    Exit;

  img.Visible := True;
  img.BringToFront;
  PermissionsService.RequestPermissions([fPermissionCamera],
    CameraPermissionRequestResult, ExplainReason);
end;
procedure TfrmPrincipal.imScannerProdutosClick(Sender: TObject);
begin
  img := imgCameraProdutos;
  edcodebar := edcodebarprodutos;

  if (img = nil) or (edcodebar = nil) then
    Exit;

  img.Visible := true;
  img.BringToFront;
  PermissionsService.RequestPermissions([fPermissionCamera],
    CameraPermissionRequestResult, ExplainReason);
end;

procedure TfrmPrincipal.lvInventarioItemClick(const Sender: TObject;
  const AItem: TListViewItem);
begin
  if AItem = nil then
    Exit;

  if frmInventario <> nil then
    Application.CreateForm(TfrmInventario, frmInventario);

  frmInventario.codebar := GetListaItemString(AItem, 'Codebar');
  frmInventario.edAcerto.Text := '';

  try
    frmInventario.Show;

  except
    frmInventario.Free;
  end;
end;

procedure TfrmPrincipal.ShowQtdDialog(const Initial: string; const AOnOk: TProc<Integer>);
begin
  TQtyDialogHelper.Create(Self, Initial, AOnOk);
end;

procedure TfrmPrincipal.btnAplicarQtdClick(Sender: TObject);
var
  Item: TListViewItem;
  QtdStr: string;
  UsarSelecionados: Boolean;
begin
  UsarSelecionados := False;

  if Assigned(FListaImpressaoSelecionados) and (FListaImpressaoSelecionados.Selected is TListViewItem) then
  begin
    Item := TListViewItem(FListaImpressaoSelecionados.Selected);
    QtdStr := IfThen(Trim(GetListaItemString(Item, 'Qtd')) <> '', GetListaItemString(Item, 'Qtd'), '1');
    UsarSelecionados := True;
  end
  else
  begin
    if not Assigned(FListaImpressao) then
      Exit;

    if not (FListaImpressao.Selected is TListViewItem) then
    begin
      TDialogService.ShowMessage('Selecione um produto na lista.');
      Exit;
    end;

    Item := TListViewItem(FListaImpressao.Selected);
    QtdStr := IfThen(Trim(GetListaItemString(Item, 'Qtd')) <> '', GetListaItemString(Item, 'Qtd'), '1');
  end;

  ShowQtdDialog(QtdStr,
    procedure(QtdLocal: Integer)
    var
      Cod: string;
      ItemTopo: TListViewItem;
      J: Integer;
    begin
      if QtdLocal <= 0 then
        Exit;

      Cod := GetListaItemString(Item, 'CodProduto');
      SetListaItemString(Item, 'Qtd', IntToStr(QtdLocal));
      Item.Detail := 'Cod: ' + Cod + '  Qtd: ' + IntToStr(QtdLocal);
      Item.Invalidate;

      if UsarSelecionados and Assigned(FListaImpressaoSelecionados) then
      begin
        for J := 0 to FListaImpressaoSelecionados.Items.Count - 1 do
        begin
          if not (FListaImpressaoSelecionados.Items[J] is TListViewItem) then
            Continue;
          ItemTopo := TListViewItem(FListaImpressaoSelecionados.Items[J]);
          if SameText(Trim(GetListaItemString(ItemTopo, 'CodProduto')), Trim(Cod)) then
          begin
            SetListaItemString(ItemTopo, 'Qtd', IntToStr(QtdLocal));
            ItemTopo.Detail := 'Cod: ' + Cod + '  Qtd: ' + IntToStr(QtdLocal);
            ItemTopo.Invalidate;
            Break;
          end;
        end;
      end;

      if Assigned(FListaImpressaoSelecionados) then
        FListaImpressaoSelecionados.Repaint;
      if Assigned(FListaImpressao) then
        FListaImpressao.Repaint;
    end);
end;
procedure TfrmPrincipal.lvSelecionadosItemClick(const Sender: TObject;
  const AItem: TListViewItem);
var
  QtdStr: string;
  Cod: string;
  ItemTopo: TListViewItem;
  QtdInt: Integer;
begin
  if FIgnoreNextSelecionadosClick then
  begin
    FIgnoreNextSelecionadosClick := False;
    Exit;
  end;
  if Assigned(FListaImpressaoSelecionados) then
  begin
    if FLastSelDownPoint.X >= (FListaImpressaoSelecionados.Width - 40) then
    begin
      FListaImpressaoSelecionados.Items.Delete(AItem.Index);
      Exit;
    end;
  end;
  if (AItem = nil) or (not Assigned(FListaImpressaoSelecionados)) then
    Exit;

  FListaImpressaoSelecionados.ItemIndex := AItem.Index;

  QtdStr := Trim(GetListaItemString(AItem, 'Qtd'));
  if QtdStr = '' then
    QtdStr := '1';

  ShowQtdDialog(QtdStr,
    procedure(QtdLocal: Integer)
    var
      J: Integer;
    begin
      if QtdLocal <= 0 then
        Exit;

      Cod := Trim(GetListaItemString(AItem, 'CodProduto'));
      SetListaItemString(AItem, 'Qtd', IntToStr(QtdLocal));
      AItem.Detail := IntToStr(QtdLocal);
      AItem.Invalidate;
      begin
        var TxtQtd := TListItemText(AItem.Objects.FindDrawable('QtdEdit'));
        if TxtQtd <> nil then
          TxtQtd.Text := IntToStr(QtdLocal);
        var TxtDetail := TListItemText(AItem.Objects.FindDrawable('ItemDetailSel'));
        if TxtDetail <> nil then
          TxtDetail.Text := 'Cod: ' + Cod;
      end;

      if Assigned(FListaImpressaoSelecionados) and (Cod <> '') then
      begin
        for J := 0 to FListaImpressaoSelecionados.Items.Count - 1 do
        begin
          if not (FListaImpressaoSelecionados.Items[J] is TListViewItem) then
            Continue;
          ItemTopo := TListViewItem(FListaImpressaoSelecionados.Items[J]);
          if SameText(Trim(GetListaItemString(ItemTopo, 'CodProduto')), Cod) then
          begin
            SetListaItemString(ItemTopo, 'Qtd', IntToStr(QtdLocal));
            ItemTopo.Detail := 'Cod: ' + Cod + '  Qtd: ' + IntToStr(QtdLocal);
            ItemTopo.Invalidate;
            begin
              var Tq := TListItemText(ItemTopo.Objects.FindDrawable('QtdEdit'));
              if Tq <> nil then
                Tq.Text := IntToStr(QtdLocal);
              var Td := TListItemText(ItemTopo.Objects.FindDrawable('ItemDetailSel'));
              if Td <> nil then
                Td.Text := 'Cod: ' + Cod;
            end;
            Break;
          end;
        end;
      end;

      if Assigned(FListaImpressaoSelecionados) then
      begin
        FListaImpressaoSelecionados.Items.EndUpdate;
        FListaImpressaoSelecionados.Items.BeginUpdate;
        FListaImpressaoSelecionados.Items.EndUpdate;
        FListaImpressaoSelecionados.Repaint;
      end;
      if Assigned(FListaImpressao) then
      begin
        FListaImpressao.Items.EndUpdate;
        FListaImpressao.Items.BeginUpdate;
        FListaImpressao.Items.EndUpdate;
        FListaImpressao.Repaint;
      end;
    end);
end;

procedure TfrmPrincipal.lvSelecionadosUpdateObjects(const Sender: TObject;
  const AItem: TListViewItem);
var
  TxtProduto: TListItemText;
  TxtQtd: TListItemText;
  TxtDetail: TListItemText;
  QtdStr: string;
begin
  if AItem = nil then
    Exit;

  TxtProduto := TListItemText(AItem.Objects.FindDrawable('Produto'));
  if TxtProduto <> nil then
    TxtProduto.Text := AItem.Text;

  TxtQtd := TListItemText(AItem.Objects.FindDrawable('QtdEdit'));
  if TxtQtd <> nil then
  begin
    QtdStr := Trim(GetListaItemString(AItem, 'Qtd'));
    if QtdStr = '' then
      QtdStr := '1';
    TxtQtd.Text := QtdStr;
  end
  else
  begin
    QtdStr := Trim(GetListaItemString(AItem, 'Qtd'));
    if QtdStr = '' then
      QtdStr := '1';
    AItem.Detail := QtdStr;
  end;

  TxtDetail := TListItemText(AItem.Objects.FindDrawable('ItemDetailSel'));
  if TxtDetail <> nil then
    TxtDetail.Text := 'Cod: ' + GetListaItemString(AItem, 'CodProduto');

  SetListItemImage(AItem, GetListaItemString(AItem, 'ImgBase64'));

  if Assigned(FImgExcluir) then
  begin
    var ImgExObj := AItem.Objects.FindDrawable('ImgExcluir');
    if ImgExObj is TListItemImage then
    begin
      var ImgEx := TListItemImage(ImgExObj);
      if ImgEx.Bitmap = nil then
      begin
        ImgEx.Bitmap := TBitmap.Create;
        ImgEx.OwnsBitmap := True;
      end;
      ImgEx.Bitmap.Assign(FImgExcluir);
    end;
  end;
end;

procedure TfrmPrincipal.lvSelecionadosItemClickEx(const Sender: TObject; const AItem: TListViewItem; const ALocal, AScreen: TPointF);
var
  Obj: TObject;
  Rect: TRectF;
begin
  if AItem = nil then
    Exit;

  Obj := AItem.Objects.FindDrawable('ImgExcluir');
  if Obj is TListItemDrawable then
  begin
    Rect := TListItemDrawable(Obj).LocalRect;
    if Rect.Contains(ALocal) then
    begin
      FIgnoreNextSelecionadosClick := True;
      if Assigned(FListaImpressaoSelecionados) then
        FListaImpressaoSelecionados.Items.Delete(AItem.Index);
      Exit;
    end;
  end;
end;

procedure TfrmPrincipal.lvSelecionadosMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Single);
begin
  FLastSelDownPoint := PointF(X, Y);
end;

procedure TfrmPrincipal.lvImpressaoItemClick(const Sender: TObject; const AItem: TListViewItem);
begin
  if AItem = nil then
    Exit;

  AdicionarOuAtualizarSelecionado(
    Trim(GetListaItemString(AItem, 'CodProduto')),
    AItem.Text,
    IfThen(Trim(GetListaItemString(AItem, 'Qtd')) <> '', GetListaItemString(AItem, 'Qtd'), '1'),
    GetListaItemString(AItem, 'Codebar'),
    GetListaItemString(AItem, 'ImgBase64'));
end;

procedure TfrmPrincipal.lvImpressaoUpdateObjects(const Sender: TObject; const AItem: TListViewItem);
var
  TxtProduto: TListItemText;
  TxtQtd: TListItemText;
  TxtDetail: TListItemText;
  Cod, QtdStr: string;
begin
  if AItem = nil then
    Exit;

  TxtProduto := TListItemText(AItem.Objects.FindDrawable('Produto'));
  if TxtProduto <> nil then
    TxtProduto.Text := AItem.Text;

  Cod := GetListaItemString(AItem, 'CodProduto');
  QtdStr := Trim(GetListaItemString(AItem, 'Qtd'));
  if QtdStr = '' then
    QtdStr := '1';

  TxtQtd := TListItemText(AItem.Objects.FindDrawable('QtdEdit'));
  if TxtQtd <> nil then
    TxtQtd.Text := 'Qtd: ' + QtdStr;

  TxtDetail := TListItemText(AItem.Objects.FindDrawable('Detail'));
  if TxtDetail = nil then
    TxtDetail := TListItemText(AItem.Objects.FindDrawable('ItemDetailSel'));
  if TxtDetail <> nil then
    TxtDetail.Text := 'Cod: ' + Cod + '  Qtd: ' + QtdStr;

  SetListItemImage(AItem, GetListaItemString(AItem, 'ImgBase64'));
end;

procedure TfrmPrincipal.lvAvisoEstoqueUpdateObjects(const Sender: TObject; const AItem: TListViewItem);
var
  Txt: TListItemText;
begin
  if AItem = nil then
    Exit;

  Txt := TListItemText(AItem.Objects.FindDrawable('Text'));
  if Txt <> nil then
    Txt.Text := AItem.Text;

  Txt := TListItemText(AItem.Objects.FindDrawable('Detail'));
  if Txt <> nil then
    Txt.Text := AItem.Detail;

  SetListItemImage(AItem, GetListaItemString(AItem, 'ImgBase64'));
end;

procedure TfrmPrincipal.btnImprimirClick(Sender: TObject);
var
  PrinterPath: string;
begin
  if not Assigned(FListaImpressaoSelecionados) or (FListaImpressaoSelecionados.Items.Count = 0) then
  begin
    TDialogService.ShowMessage('Selecione um item da lista para imprimir.');
    Exit;
  end;

  if not Assigned(FcbImpressora) or (FcbImpressora.ItemIndex < 0) then
  begin
    TDialogService.ShowMessage('Selecione uma impressora.');
    Exit;
  end;

  PrinterPath := Trim(FcbImpressora.Items[FcbImpressora.ItemIndex]);
  if PrinterPath = '' then
  begin
    TDialogService.ShowMessage('Selecione uma impressora.');
    Exit;
  end;

  TDialogService.MessageDialog('Confirmar impressao?', TMsgDlgType.mtConfirmation,
    [TMsgDlgBtn.mbYes, TMsgDlgBtn.mbNo], TMsgDlgBtn.mbNo, 0,
    procedure(const AResult: TModalResult)
    var
      DM: TDMRest;
      Erro: string;
      Item: TListViewItem;
      Cod, QtdStr: string;
      Qtd: Integer;
      J: Integer;
    begin
      if AResult <> mrYes then
        Exit;

      DM := TDMRest.Create(nil);
      try
        for J := 0 to FListaImpressaoSelecionados.Items.Count - 1 do
        begin
          if not (FListaImpressaoSelecionados.Items[J] is TListViewItem) then
            Continue;
          Item := TListViewItem(FListaImpressaoSelecionados.Items[J]);
          Cod := Trim(GetListaItemString(Item, 'CodProduto'));
          if Cod = '' then
            Continue;

          QtdStr := Trim(GetListaItemString(Item, 'Qtd'));
          Qtd := StrToIntDef(QtdStr, 1);
          if Qtd <= 0 then
            Qtd := 1;

          if not DM.ImprimirEtiqueta(Cod, IntToStr(Qtd), Erro, PrinterPath) then
          begin
            TDialogService.ShowMessage('Erro ao imprimir produto ' + Cod + ': ' + Erro);
            Exit;
          end;
        end;
      finally
        DM.Free;
      end;

      TDialogService.ShowMessage('Etiquetas enviadas para impressao.');
    end);
end;
procedure TfrmPrincipal.lvInventarioUpdateObjects(const Sender: TObject;
  const AItem: TListViewItem);
var
  TxtProduto: TListItemText;
  TxtEstoque: TListItemText;
  TxtCodebar: TListItemText;
  TxtDt: TListItemText;
  TxtExtra: TListItemText;
  DtStr: string;
  CodStr: string;
begin
  DtStr := '';
  if AItem = nil then
    Exit;

  TxtProduto := TListItemText(AItem.Objects.FindDrawable('Produto'));
  if TxtProduto <> nil then
    TxtProduto.Text := GetListaItemString(AItem, 'Produto');

  TxtEstoque := TListItemText(AItem.Objects.FindDrawable('Estoque'));
  if TxtEstoque <> nil then
    TxtEstoque.Text := GetListaItemString(AItem, 'Estoque');

  TxtCodebar := TListItemText(AItem.Objects.FindDrawable('Codebar'));
  if TxtCodebar <> nil then
    TxtCodebar.Text := GetListaItemString(AItem, 'Codebar');

  TxtDt := TListItemText(AItem.Objects.FindDrawable('DtAcerto'));
  if TxtDt <> nil then
  begin
    DtStr := GetListaItemString(AItem, 'DtAcerto');
    TxtDt.Text := DtStr;
    if DtStr <> '' then
      TListItemImage(AItem.Objects.FindDrawable('ImgCheck')).Bitmap := imgCheck.Bitmap;
  end;


  CodStr := GetListaItemString(AItem, 'CodProduto');
  TxtExtra := TListItemText(AItem.Objects.FindDrawable('Text6'));
  if TxtExtra <> nil then
  begin
    if DtStr <> '' then
      TxtExtra.Text := 'Cod: ' + CodStr + '  Dt: ' + DtStr
    else
      TxtExtra.Text := 'Cod: ' + CodStr;
  end;

  SetListItemImage(AItem, GetListaItemString(AItem, 'ImgBase64'));
end;
procedure TfrmPrincipal.btnLimparImpressaoClick(Sender: TObject);
begin
  if Assigned(FEdCodebarImpressao) then
    FEdCodebarImpressao.Text := '';
  if Assigned(FEdCodigoImpressao) then
    FEdCodigoImpressao.Text := '';

  if Assigned(FListaImpressao) then
  begin
    FListaImpressao.ItemIndex := -1;
    FListaImpressao.Items.Clear;
  end;

  if Assigned(FListaImpressaoSelecionados) then
  begin
    FListaImpressaoSelecionados.ItemIndex := -1;
    FListaImpressaoSelecionados.Items.Clear;
  end;
end;
procedure TfrmPrincipal.rAvisoEstoqueClick(Sender: TObject);
begin
  CarregarMenu(6);
end;

procedure TfrmPrincipal.rEntradasClick(Sender: TObject);
begin
  CarregarMenu(3);
end;

procedure TfrmPrincipal.rIventarioClick(Sender: TObject);
begin
  CarregarMenu(2);
end;

procedure TfrmPrincipal.rProdutosClick(Sender: TObject);
begin
  CarregarMenu(1);
end;

procedure TfrmPrincipal.rSaidasClick(Sender: TObject);
begin
  CarregarMenu(4);
end;

procedure TfrmPrincipal.imImpressaoClick(Sender: TObject);
begin
  CarregarMenu(5);
end;

end.






















































