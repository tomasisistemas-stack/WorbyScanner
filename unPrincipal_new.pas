unit unPrincipal;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Objects,
  ZXing.BarcodeFormat, ZXing.ReadResult, ZXing.ScanManager,   System.Permissions,
  FMX.Controls.Presentation, FMX.Edit, FMX.Layouts, FMX.StdCtrls, FMX.TabControl,
  FMX.Platform, FMX.Media, FMX.ListView.Types, FMX.ListView.Appearances,
  FMX.ListView.Adapters.Base, FMX.ListView, FMX.ListBox, FMX.DateTimeCtrls,
  System.ImageList, FMX.ImgList, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Data.Bind.EngExt, Fmx.Bind.DBEngExt, System.Rtti, System.Bindings.Outputs, System.StrUtils, System.Generics.Collections,
  Fmx.Bind.Editors, Data.Bind.Components, Data.Bind.DBScope, Data.Bind.Controls,
  Fmx.Bind.Navigator, unDMRest;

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
    imScannerProdutos: TImage;
    CameraComponent: TCameraComponent;
    VertScrollBox1: TVertScrollBox;
    imgCameraProdutos: TImage;
    ListBox1: TListBox;
    ListBoxItem1: TListBoxItem;
    lbDescProduto: TListBoxItem;
    ListBoxItem2: TListBoxItem;
    lbUnidade: TListBoxItem;
    ListBoxItem3: TListBoxItem;
    lbQtdeEstoque: TListBoxItem;
    ListBoxItem4: TListBoxItem;
    lbQtdReservada: TListBoxItem;
    Preco: TListBoxItem;
    lbPreco: TListBoxItem;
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
    imgCameraInventario: TImage;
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
    procedure rProdutosClick(Sender: TObject);
    procedure rIventarioClick(Sender: TObject);
    procedure rEntradasClick(Sender: TObject);
    procedure rSaidasClick(Sender: TObject);
    procedure imScannerProdutosClick(Sender: TObject);
    procedure CameraComponentSampleBufferReady(Sender: TObject;
      const ATime: TMediaTime);
    procedure FormCreate(Sender: TObject);
    procedure edcodebarProdutosChange(Sender: TObject);
    procedure imgPesqInventarioClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edcodebarInventarioChange(Sender: TObject);
    procedure imScannerInventarioClick(Sender: TObject);
    procedure lvInventarioItemClick(const Sender: TObject;
      const AItem: TListViewItem);
    procedure lvInventarioUpdateObjects(const Sender: TObject;
      const AItem: TListViewItem);
    procedure lvImpressaoItemClick(const Sender: TObject; const AItem: TListViewItem);
    procedure lvSelecionadosItemClick(const Sender: TObject; const AItem: TListViewItem);
    procedure lvSelecionadosUpdateObjects(const Sender: TObject; const AItem: TListViewItem);
    procedure imgPesqEntradaClick(Sender: TObject);
    procedure imImpressaoClick(Sender: TObject);
    procedure imScannerImpressaoClick(Sender: TObject);
    procedure imgPesqImpressaoClick(Sender: TObject);
    procedure btnAplicarQtdClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
  private
    fPermissionCamera: String;
    fScanInProgress: Boolean;
    fFrameTake: Integer;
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
    ImgCheck: TImage;

    FBloquearPesquisaImpressao: Boolean;
    FBtnAplicarQtd: TButton;
    procedure CarregarMenu(Menu: Integer);
    procedure CameraPermissionRequestResult(Sender: TObject;
      const APermissions: TClassicStringDynArray;
      const AGrantResults: TClassicPermissionStatusDynArray);
    procedure ExplainReason(Sender: TObject; const APermissions: TClassicStringDynArray;
      const APostRationaleProc: TProc);
    procedure ParseImage;
    function AppEvent(AAppEvent: TApplicationEvent; AContext: TObject): Boolean;
    procedure BuscarProdutoPorCodeBar;
    procedure CarregarListaImpressao(const AFiltroDescricaoOuCodigo, ACodebar: string);
    procedure edCodeBarImpressaoChange(Sender: TObject);
    function GetListaItemString(const AItem: TListViewItem; const AIndex: string): string;
    procedure SetListaItemString(const AItem: TListViewItem; const AIndex, AValue: string);
    function FindSelecionadoPorCod(const ACod: string): TListViewItem;
    procedure AdicionarOuAtualizarSelecionado(const ACod, ADesc, AQtd, ACodebar: string);
    procedure CarregarImpressoras;

    procedure LimparCampos;
    procedure CarregarListaEntrada;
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
  unInventario,
  Loading;

procedure TfrmPrincipal.CameraComponentSampleBufferReady(Sender: TObject;
  const ATime: TMediaTime);
begin
  TThread.Synchronize(TThread.CurrentThread,
  procedure
  begin
    CameraComponent.SampleBufferToBitmap(img.Bitmap, True);

    if (fScanInProgress) then
    begin
      exit;
    end;

    { This code will take every 4 frame. }
    inc(fFrameTake);
    if (fFrameTake mod 4 <> 0) then
    begin
      exit;
    end;

    if Assigned(fScanBitmap) then
      FreeAndNil(fScanBitmap);

    fScanBitmap := TBitmap.Create();
    fScanBitmap.Assign(img.Bitmap);

    ParseImage;
  end);
end;

procedure TfrmPrincipal.ParseImage;
begin

  TThread.CreateAnonymousThread(
    procedure
    var
      ReadResult: TReadResult;
      ScanManager: TScanManager;

    begin
      try
        fScanInProgress := True;
        ScanManager := TScanManager.Create(TBarcodeFormat.Auto, nil);

        try

          ReadResult := ScanManager.Scan(fScanBitmap);

        except
          on E: Exception do
          begin

            TThread.Synchronize(TThread.CurrentThread,
              procedure
              begin
                edcodebar.Text := E.Message;
              end);

            exit;
          end;

        end;

        TThread.Synchronize(TThread.CurrentThread,
          procedure
          begin

            if (Length(edcodebar.Text) > 10) then
            begin
              edcodebar.Text := '*';
            end;

            edcodebar.Text := edcodebar.Text + '*';
            if (ReadResult <> nil) then
            begin
              edcodebar.Text := ReadResult.Text;
              CameraComponent.Active := false;
              img.Visible := false;
              //BuscarProdutoPorCodeBar;
            end
            else begin
              if edcodebar.Text = '**********' then
              begin
                CameraComponent.Active := false;
                img.Visible := false;
                edcodebar.Text := '';
              end;
            end;

          end);

      finally
        if ReadResult <> nil then
          FreeAndNil(ReadResult);

        ScanManager.Free;
        fScanInProgress := false;
      end;

    end).Start();

end;

procedure TfrmPrincipal.CarregarListaInventario;
var
  DM : TDMRest;
  sParams : TStringList;
begin
  if trim(edcodebarInventario.Text) = '' then
{    if length(trim(edDescIventario.Text)) < 3 then
    begin
      showmessage('Pesquisa tem que ter mínimo 3 caracteres!');
      exit;
    end;
 }
  TLoading.show(frmPrincipal, 'Carregando...');

  TThread.CreateAnonymousThread(procedure
  begin
    FDMemTableInv.active := false;
    DM := TDMRest.Create(nil);
    sParams := TStringList.Create;
    sParams.Add('dt_ini:'+formatdatetime('dd/mm/yyyy', edDtIniInv.Date));
    sParams.Add('dt_fim:'+formatdatetime('dd/mm/yyyy', edDtFimInv.Date));
    sParams.Add('desc:'+edDescIventario.Text);
    sParams.Add('codebar:'+edcodebarInventario.Text);
    dm.Execute('inventario', 'application/json', sParams);

    if not dm.FDMemTable.IsEmpty then
    begin
      FDMemTableInv.active := true;
      FDMemTableInv.CopyDataSet(dm.FDMemTable, [coRestart, coAppend]);
    end;


    TThread.Synchronize(nil, procedure
      var
        FNome, FCod, FBarra: TField;
      begin
      tLoading.Hide;
      edcodebarInventario.text := '';
    end);

  end).start;
end;


procedure TfrmPrincipal.CarregarListaEntrada;
var
  DM : TDMRest;
  sParams : TStringList;
begin
  TLoading.show(frmPrincipal, 'Carregando...');

  TThread.CreateAnonymousThread(procedure
  begin
    FDMemTableEnt.active := false;
    DM := TDMRest.Create(nil);
    sParams := TStringList.Create;
    sParams.Add('dt_ini:'+formatdatetime('dd.mm.yyyy', edDtIniEnt.Date));
    sParams.Add('dt_fim:'+formatdatetime('dd.mm.yyyy', edDtFimEnt.Date));
    sParams.Add('nr_oc:'+edNrOC.Text);
    sParams.Add('forn:'+EdFornecedor.Text);

    dm.Execute('ListaOrdemCompras', 'application/json', sParams);

    if not dm.FDMemTable.IsEmpty then
    begin
      FDMemTableEnt.active := true;
      FDMemTableEnt.CopyDataSet(dm.FDMemTable, [coRestart, coAppend]);
    end;


    TThread.Synchronize(nil, procedure
      var
        FNome, FCod, FBarra: TField;
      begin
      tLoading.Hide;
    end);

  end).start;
end;


procedure TfrmPrincipal.LimparCampos;
begin
  lbDescProduto.Text := '';
  lbQtdeEstoque.Text := '';
  lbQtdReservada.Text := '';
  lbUnidade.Text := '';
  lbPreco.Text := '';
end;

procedure TfrmPrincipal.BuscarProdutoPorCodeBar;
var
  DM : TDMRest;
  sParams : TStringList;
begin
  TLoading.show(frmInventario, 'Carregando...');

  TThread.CreateAnonymousThread(procedure
  begin
    LimparCampos;
    DM := TDMRest.Create(nil);
    sParams := TStringList.Create;
    sParams.Add('codebar:'+edcodebar.Text);
    dm.Execute('codigobarra', 'application/json', sParams);

    lbDescProduto.Text := dm.FDMemTable.FieldByName('produto').AsString;
    lbQtdeEstoque.Text := formatfloat('0', dm.FDMemTable.FieldByName('qtdEstoque').AsFloat);
    lbQtdReservada.Text := dm.FDMemTable.FieldByName('qtdReservado').AsString;
    lbUnidade.Text := dm.FDMemTable.FieldByName('unidade').AsString;
    lbPreco.Text := formatfloat('R$ #,###,##0.00', dm.FDMemTable.FieldByName('precoVenda').AsFloat);
    edcodebar.text := '';
    TThread.Synchronize(nil, procedure
      var
        FNome, FCod, FBarra: TField;
      begin
      tLoading.Hide;
    end);

  end).start;

end;

function TfrmPrincipal.GetListaItemString(const AItem: TListViewItem; const AIndex: string): string;
begin
  if (AItem = nil) or (not AItem.HasData[AIndex]) then
    Exit('');

  if AItem.Data[AIndex].IsEmpty then
    Exit('');

  Result := AItem.Data[AIndex].ToString;
end;

procedure TfrmPrincipal.SetListaItemString(const AItem: TListViewItem; const AIndex, AValue: string);
begin
  if AItem = nil then
    Exit;

  AItem.Data[AIndex] := TValue.From<String>(AValue);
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

procedure TfrmPrincipal.AdicionarOuAtualizarSelecionado(const ACod, ADesc, AQtd, ACodebar: string);
var
  ItemSel: TListViewItem;
  QtdLocal: string;
begin
  if (Trim(ACod) = '') or (not Assigned(FListaImpressaoSelecionados)) then
    Exit;

  ItemSel := FindSelecionadoPorCod(ACod);
  if ItemSel = nil then
    ItemSel := FListaImpressaoSelecionados.Items.Add;

  ItemSel.Text := ADesc;
  QtdLocal := Trim(AQtd);
  if QtdLocal = '' then
    QtdLocal := '1';

  SetListaItemString(ItemSel, 'CodProduto', Trim(ACod));
  SetListaItemString(ItemSel, 'Qtd', QtdLocal);
  SetListaItemString(ItemSel, 'Codebar', Trim(ACodebar));
  ItemSel.Detail := QtdLocal;
end;

procedure TfrmPrincipal.CarregarImpressoras;
var
  DM: TDMRest;
  Lista: TStringList;
  Erro: string;
begin
  if not Assigned(FcbImpressora) then
    Exit;

  DM := TDMRest.Create(nil);
  Lista := TStringList.Create;
  try
    if DM.ListarImpressoras(Lista, Erro) then
    begin
      FcbImpressora.Items.BeginUpdate;
      try
        FcbImpressora.Items.Assign(Lista);
      finally
        FcbImpressora.Items.EndUpdate;
      end;
      if (FcbImpressora.Items.Count > 0) and (FcbImpressora.ItemIndex < 0) then
        FcbImpressora.ItemIndex := 0;
    end
    else if Erro <> '' then
      TDialogService.ShowMessage(Erro);
  finally
    Lista.Free;
    DM.Free;
  end;
end;
procedure TfrmPrincipal.CarregarListaImpressao(const AFiltroDescricaoOuCodigo, ACodebar: string);
var
  DM: TDMRest;
  SParams: TStringList;
  Item: TListViewItem;
begin
  if (Trim(AFiltroDescricaoOuCodigo) = '') and (Trim(ACodebar) = '') then
  begin
    if Assigned(FListaImpressao) then
      FListaImpressao.Items.Clear;
    Exit;
  end;

  TLoading.Show(frmPrincipal, 'Carregando...');

  TThread.CreateAnonymousThread(procedure
  begin
    DM := TDMRest.Create(nil);
    SParams := TStringList.Create;
    try
      SParams.Add('desc:' + Trim(AFiltroDescricaoOuCodigo));
      SParams.Add('codebar:' + Trim(ACodebar));

      DM.Execute('produtoslista', 'application/json', SParams);

      TThread.Synchronize(nil, procedure
      var
        FNome, FCod, FBarra: TField;
      begin
        if Assigned(FListaImpressao) then
        begin
          FListaImpressao.BeginUpdate;
          try
            FListaImpressao.Items.Clear;
            DM.FDMemTable.First;
            while not DM.FDMemTable.Eof do
            begin
              Item := FListaImpressao.Items.Add;

              FNome := DM.FDMemTable.FindField('nomProduto');
              if FNome = nil then FNome := DM.FDMemTable.FindField('NOM_PRODUTO');
              if FNome = nil then FNome := DM.FDMemTable.FindField('nom_produto');

              FCod := DM.FDMemTable.FindField('codProduto');
              if FCod = nil then FCod := DM.FDMemTable.FindField('COD_PRODUTO');
              if FCod = nil then FCod := DM.FDMemTable.FindField('cod_produto');

              FBarra := DM.FDMemTable.FindField('codigoBarra');
              if FBarra = nil then FBarra := DM.FDMemTable.FindField('CODIGO_BARRA');
              if FBarra = nil then FBarra := DM.FDMemTable.FindField('codigo_barra');

              Item.Text := IfThen(FNome <> nil, FNome.AsString, '');
              SetListaItemString(Item, 'Codebar', IfThen(FBarra <> nil, FBarra.AsString, ''));
              SetListaItemString(Item, 'CodProduto', IfThen(FCod <> nil, FCod.AsString, ''));
              SetListaItemString(Item, 'Qtd', '1');
              Item.Detail := 'Cod: ' + IfThen(FCod <> nil, FCod.AsString, '') + '  Qtd: 1';
              DM.FDMemTable.Next;
            end;
          finally
            FListaImpressao.EndUpdate;
          end;

        end;

        TLoading.Hide;
      end);
    finally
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
    CameraComponent.Active := false;
    CameraComponent.Quality := FMX.Media.TVideoCaptureQuality.MediumQuality;
    CameraComponent.Kind := FMX.Media.TCameraKind.BackCamera;
    CameraComponent.FocusMode := FMX.Media.TFocusMode.ContinuousAutoFocus;
    CameraComponent.Active := True;

  end
  else
    TDialogService.ShowMessage
      ('É requerido a permissão para acessar a camêra.')

end;

procedure TfrmPrincipal.CarregarMenu(Menu:Integer);
begin
  rProdutos.Opacity := 0.4;
  rIventario.Opacity := 0.4;
  rEntradas.Opacity := 0.4;
  rImpressao.Opacity := 0.4;
  rSaidas.Opacity := 0.4;

  case menu of
     1 : begin
       rProdutos.Opacity := 1;
       lbMenu.Text := lbProdutos.Text;
       imgMenu.Bitmap := ImProdutos.Bitmap;
       tcMenu.ActiveTab := tbProdutos;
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
 if length(edcodebarProdutos.Text) = 13 then
   BuscarProdutoPorCodeBar;
end;

procedure TfrmPrincipal.ExplainReason(Sender: TObject;
  const APermissions: TClassicStringDynArray; const APostRationaleProc: TProc);
begin

  TDialogService.ShowMessage
    ('O aplicativo necessita acessar a Câmera para escanear o código de barras...',
    procedure(const AResult: TModalResult)
    begin
      APostRationaleProc;
    end);
end;

function TfrmPrincipal.AppEvent(AAppEvent: TApplicationEvent;
AContext: TObject): Boolean;
begin
  case AAppEvent of
  TApplicationEvent.WillBecomeInactive, TApplicationEvent.EnteredBackground,
      TApplicationEvent.WillTerminate:
      CameraComponent.Active := false;
  end;
end;

procedure TfrmPrincipal.FormCreate(Sender: TObject);
var
  AppEventSvc: IFMXApplicationEventService;
begin
  if TPlatformServices.Current.SupportsPlatformService
    (IFMXApplicationEventService, IInterface(AppEventSvc)) then
  begin
    AppEventSvc.SetApplicationEventHandler(AppEvent);
  end;

  fFrameTake := 0;
  fScanBitmap := nil;

  if FDMemTableInv = nil then
    FDMemTableInv := TFDMemTable.Create(Self);
  if FDMemTableEnt = nil then
    FDMemTableEnt := TFDMemTable.Create(Self);
  if ImgCheck = nil then
  begin
    ImgCheck := TImage.Create(Self);
    ImgCheck.Visible := False;
    if FileExists(ExtractFilePath(ParamStr(0)) + 'iconfinder_checkmark-24_103184.png') then
      ImgCheck.Bitmap.LoadFromFile(ExtractFilePath(ParamStr(0)) + 'iconfinder_checkmark-24_103184.png');
  end;

{$IFDEF ANDROID}
  fPermissionCamera := JStringToString(TJManifest_permission.JavaClass.CAMERA);
{$ENDIF}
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

  if Assigned(FBtnAplicarQtd) then
    FBtnAplicarQtd.OnClick := btnAplicarQtdClick;
end;

procedure TfrmPrincipal.FormShow(Sender: TObject);
begin
  edDtIniInv.Date  := now - 30;
  edDtFimInv.Date  := now;
end;

procedure TfrmPrincipal.imScannerInventarioClick(Sender: TObject);
begin
  img := imgCameraInventario;
  edcodebar := edcodebarInventario;

  img.Visible := true;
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

procedure TfrmPrincipal.imScannerImpressaoClick(Sender: TObject);
begin
  img := FImgCameraImpressao;
  edcodebar := FEdCodebarImpressao;

  if (img = nil) or (edcodebar = nil) then
    Exit;

  img.Visible := True;
  PermissionsService.RequestPermissions([fPermissionCamera],
    CameraPermissionRequestResult, ExplainReason);
end;
procedure TfrmPrincipal.imScannerProdutosClick(Sender: TObject);
begin
  img := imgCameraProdutos;
  edcodebar := edcodebarprodutos;

  img.Visible := true;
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

procedure TfrmPrincipal.btnAplicarQtdClick(Sender: TObject);
var
  Item: TListViewItem;
  Qtd: Integer;
  Cod: string;
  UsarSelecionados: Boolean;
  Codebar: string;
  I: Integer;
  ItemTopo: TListViewItem;
  QtdStr: string;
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

  if not InputQuery('Quantidade', 'Informe a quantidade', QtdStr) then
    Exit;

  Qtd := StrToIntDef(QtdStr, 0);
  if Qtd <= 0 then
  begin
    TDialogService.ShowMessage('Quantidade invalida.');
    Exit;
  end;

  Cod := GetListaItemString(Item, 'CodProduto');
  Codebar := GetListaItemString(Item, 'Codebar');
  SetListaItemString(Item, 'Qtd', IntToStr(Qtd));
  Item.Detail := 'Cod: ' + Cod + '  Qtd: ' + IntToStr(Qtd);

  if UsarSelecionados then
  begin
    if Assigned(FListaImpressao) then
    begin
      for I := 0 to FListaImpressao.Items.Count - 1 do
      begin
        if not (FListaImpressao.Items[I] is TListViewItem) then
          Continue;
        ItemTopo := TListViewItem(FListaImpressao.Items[I]);
        if SameText(Trim(GetListaItemString(ItemTopo, 'CodProduto')), Trim(Cod)) then
        begin
          SetListaItemString(ItemTopo, 'Qtd', IntToStr(Qtd));
          ItemTopo.Detail := 'Cod: ' + Cod + '  Qtd: ' + IntToStr(Qtd);
          Break;
        end;
      end;
    end;
  end
  else
  begin
    AdicionarOuAtualizarSelecionado(Cod, Item.Text, IntToStr(Qtd), Codebar);
  end;
end;

procedure TfrmPrincipal.btnImprimirClick(Sender: TObject);
var
  DM: TDMRest;
  I: Integer;
  SelectedItem: TListViewItem;
  ImpItem: TListViewItem;
  HasChecked: Boolean;
  PrinterPath: string;
  PrinterErr: string;
  CodigoProduto: string;
  Quantidade: Integer;
  Erro: string;
begin
  if not Assigned(FListaImpressao) then
    Exit;

  HasChecked := False;
  SelectedItem := nil;
  if FListaImpressao.Selected is TListViewItem then
    SelectedItem := TListViewItem(FListaImpressao.Selected);

  PrinterPath := '';
  if Assigned(FcbImpressora) and (FcbImpressora.ItemIndex >= 0) then
    PrinterPath := Trim(FcbImpressora.Items[FcbImpressora.ItemIndex]);
  if PrinterPath = '' then
  begin
    TDialogService.ShowMessage('Selecione uma impressora.');
    Exit;
  end;

  DM := TDMRest.Create(nil);
  try
    for I := 0 to FListaImpressao.Items.Count - 1 do
    begin
      if not (FListaImpressao.Items[I] is TListViewItem) then
        Continue;

      ImpItem := TListViewItem(FListaImpressao.Items[I]);
      if not ImpItem.Checked then
        Continue;

      HasChecked := True;
      CodigoProduto := Trim(GetListaItemString(ImpItem, 'CodProduto'));
      if CodigoProduto = '' then
        Continue;

      Quantidade := StrToIntDef(Trim(GetListaItemString(ImpItem, 'Qtd')), 1);
      if Quantidade <= 0 then
        Quantidade := 1;

      if not DM.ImprimirEtiqueta(CodigoProduto, IntToStr(Quantidade), Erro, PrinterPath) then
      begin
        TDialogService.ShowMessage('Erro ao imprimir produto ' + CodigoProduto + ': ' + Erro);
        Exit;
      end;
    end;

    if (not HasChecked) and (SelectedItem <> nil) then
    begin
      CodigoProduto := Trim(GetListaItemString(SelectedItem, 'CodProduto'));
      if CodigoProduto <> '' then
      begin
        Quantidade := StrToIntDef(Trim(GetListaItemString(SelectedItem, 'Qtd')), 1);
        if Quantidade <= 0 then
          Quantidade := 1;

        if not DM.ImprimirEtiqueta(CodigoProduto, IntToStr(Quantidade), Erro, PrinterPath) then
        begin
          TDialogService.ShowMessage('Erro ao imprimir produto ' + CodigoProduto + ': ' + Erro);
          Exit;
        end;
      end;
    end
    else if not HasChecked then
    begin
      TDialogService.ShowMessage('Selecione um item da lista ou marque um produto para imprimir.');
      Exit;
    end;

    TDialogService.ShowMessage('Etiquetas enviadas para impressao.');
  finally
    DM.Free;
  end;
end;

procedure TfrmPrincipal.lvImpressaoItemClick(const Sender: TObject;
  const AItem: TListViewItem);
var
  CodProduto, Codebar, QtdTexto: string;
begin
  if AItem = nil then
    Exit;

  CodProduto := GetListaItemString(AItem, 'CodProduto');
  Codebar := GetListaItemString(AItem, 'Codebar');
  QtdTexto := GetListaItemString(AItem, 'Qtd');

  FBloquearPesquisaImpressao := True;
  try
    if (CodProduto <> '') and Assigned(FEdCodigoImpressao) then
      FEdCodigoImpressao.Text := CodProduto;

    if (Codebar <> '') and Assigned(FEdCodebarImpressao) then
      FEdCodebarImpressao.Text := Codebar;

  finally
    FBloquearPesquisaImpressao := False;
  end;

  if Assigned(FListaImpressao) then
    FListaImpressao.ItemIndex := AItem.Index;

  AdicionarOuAtualizarSelecionado(CodProduto, AItem.Text, QtdTexto, Codebar);

end;
procedure TfrmPrincipal.lvSelecionadosItemClick(const Sender: TObject;
  const AItem: TListViewItem);
var
  QtdStr: string;
  Cod: string;
  I: Integer;
  ItemTopo: TListViewItem;
  QtdInt: Integer;
begin
  if (AItem = nil) or (not Assigned(FListaImpressaoSelecionados)) then
    Exit;

  FListaImpressaoSelecionados.ItemIndex := AItem.Index;

  QtdStr := Trim(GetListaItemString(AItem, 'Qtd'));
  if QtdStr = '' then
    QtdStr := '1';

  if InputQuery('Quantidade', 'Informe a quantidade', QtdStr) then
  begin
    QtdInt := StrToIntDef(Trim(QtdStr), 0);
    if QtdInt <= 0 then
      Exit;

    Cod := Trim(GetListaItemString(AItem, 'CodProduto'));
    SetListaItemString(AItem, 'Qtd', IntToStr(QtdInt));
    AItem.Detail := IntToStr(QtdInt);

    if Assigned(FListaImpressao) and (Cod <> '') then
    begin
      for I := 0 to FListaImpressao.Items.Count - 1 do
      begin
        if not (FListaImpressao.Items[I] is TListViewItem) then
          Continue;
        ItemTopo := TListViewItem(FListaImpressao.Items[I]);
        if SameText(Trim(GetListaItemString(ItemTopo, 'CodProduto')), Cod) then
        begin
          SetListaItemString(ItemTopo, 'Qtd', IntToStr(QtdInt));
          ItemTopo.Detail := 'Cod: ' + Cod + '  Qtd: ' + IntToStr(QtdInt);
          Break;
        end;
      end;
    end;

    FListaImpressaoSelecionados.Repaint;
  end;
end;

procedure TfrmPrincipal.lvSelecionadosUpdateObjects(const Sender: TObject;
  const AItem: TListViewItem);
var
  TxtProduto: TListItemText;
  TxtQtd: TListItemText;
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
end;

procedure TfrmPrincipal.lvInventarioUpdateObjects(const Sender: TObject;
  const AItem: TListViewItem);
begin
  if TlistitemText(aitem.Objects.FindDrawable('DtAcerto')).text <> '' then
    Tlistitemimage(aitem.Objects.FindDrawable('ImgCheck')).Bitmap := imgCheck.Bitmap;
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
  CarregarImpressoras;
end;

end.





