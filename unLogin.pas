unit unLogin;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  System.IniFiles, System.IOUtils,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Objects,
  FMX.Platform,
  FMX.Controls.Presentation, FMX.Edit, FMX.Layouts, FMX.StdCtrls, unFuncoes;

type
  TfrmLogin = class(TForm)
    Layout1: TLayout;
    Image1: TImage;
    Layout2: TLayout;
    RoundRect1: TRoundRect;
    edUsuario: TEdit;
    Layout3: TLayout;
    RoundRect2: TRoundRect;
    edSenha: TEdit;
    Layout5: TLayout;
    Layout4: TLayout;
    RRAcessar: TRoundRect;
    lbAcesso: TLabel;
    lbLoginResultado: TLabel;
    lbottom: TLayout;
    lySaidas: TLayout;
    rSaidas: TRectangle;
    ImSaidas: TImage;
    lbSaidas: TLabel;
    lySair: TLayout;
    rSair: TRectangle;
    imSair: TImage;
    lbSair: TLabel;
    procedure RRAcessarClick(Sender: TObject);
    procedure imSairClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormResize(Sender: TObject);
  private
    { Private declarations }
    FScaledLargeScreen: Boolean;
    function GetConfigFile: string;
    procedure LoadLogin;
    procedure SaveLogin;
    procedure ApplyLargeScreenScale;
  public
    { Public declarations }
  end;

var
  frmLogin: TfrmLogin;

implementation

uses

   unDMRest, unPrincipal, Loading, unSafeArea;

{$R *.fmx}

procedure TfrmLogin.imSairClick(Sender: TObject);
begin
  SairdoSistema;
end;
function TfrmLogin.GetConfigFile: string;
begin
{$IFDEF ANDROID}
  Result := IncludeTrailingPathDelimiter(GetHomePath) + 'worbyscanner.ini';
{$ENDIF}
{$IFDEF MSWINDOWS}
  Result := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))) + 'worbyscanner.ini';
{$ENDIF}
end;

procedure TfrmLogin.LoadLogin;
var
  Ini: TMemIniFile;
begin
  Ini := TMemIniFile.Create(GetConfigFile);
  try
    edUsuario.Text := Ini.ReadString('login', 'usuario', edUsuario.Text);
    edSenha.Text := Ini.ReadString('login', 'senha', edSenha.Text);
  finally
    Ini.Free;
  end;
end;

procedure TfrmLogin.SaveLogin;
var
  Ini: TMemIniFile;
begin
  Ini := TMemIniFile.Create(GetConfigFile);
  try
    Ini.WriteString('login', 'usuario', Trim(edUsuario.Text));
    Ini.WriteString('login', 'senha', Trim(edSenha.Text));
    Ini.UpdateFile;
  finally
    Ini.Free;
  end;
end;

procedure TfrmLogin.FormShow(Sender: TObject);
begin
  ApplySafeArea(Self);
  ApplyLargeScreenScale;
  LoadLogin;
end;

procedure TfrmLogin.FormActivate(Sender: TObject);
begin
  // O login e criado antes de Application.Run. Neste momento a janela Android
  // ja esta anexada e os WindowInsets estao disponiveis.
  ApplySafeArea(Self);
end;

procedure TfrmLogin.FormResize(Sender: TObject);
begin
  ApplySafeArea(Self);
end;

procedure TfrmLogin.ApplyLargeScreenScale;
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

procedure TfrmLogin.RRAcessarClick(Sender: TObject);
var
  DM : TDMRest;
  sParams : TStringList;
begin
  lbLoginResultado.Visible := True;
  lbLoginResultado.Text := 'Verificando servidor...';
  Application.ProcessMessages;

  if not ChecarConexao then
  begin
    lbLoginResultado.Text := 'Servidor offline ou inacessivel';
    Exit;
  end;

  lbLoginResultado.Text := 'Carregando...';
  Application.ProcessMessages;

  DM := TDMRest.Create(nil);
  sParams := TStringList.Create;
  try
    sParams.Add('user:' + trim(edUsuario.Text));
    sParams.Add('password:' + trim(edSenha.Text));

    if not DM.Execute('login', 'text/html', sParams) then
    begin
      lbLoginResultado.Text := 'Falha ao conectar no servidor';
      Exit;
    end;

    if Trim(DM.RESTResponse.Content) <> 'Erro' then
    begin
      SaveLogin;

      if not Assigned(frmPrincipal) then
        Application.CreateForm(TfrmPrincipal, frmPrincipal);

      Application.MainForm := frmPrincipal;

      frmPrincipal.usuario := DM.RESTResponse.Content;

      frmPrincipal.Show;
      frmLogin.Close;
    end
    else
      lbLoginResultado.Text := 'Login Invalido!';
  finally
    sParams.Free;
    DM.Free;
  end;
end;
end.














