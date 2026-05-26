program WorbyScanner;

uses
  System.StartUpCopy,
  FMX.Forms,
  unLogin in 'unLogin.pas' {frmLogin},
  unDMRest in 'unDMRest.pas' {DMRest: TDataModule},
  unPrincipal in 'unPrincipal.pas' {frmPrincipal},
  Loading in 'Loading.pas',
  unInventario in 'unInventario.pas' {frmInventario},
  unFuncoes in 'unFuncoes.pas',
  unOffline in 'unOffline.pas' {frmOffline},
  unProdutoDetalhe in 'unProdutoDetalhe.pas' {frmProdutoDetalhe};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TfrmLogin, frmLogin);
  Application.CreateForm(TDMRest, DMRest);
  Application.CreateForm(TfrmInventario, frmInventario);
  Application.CreateForm(TfrmOffline, frmOffline);
  Application.Run;
end.


