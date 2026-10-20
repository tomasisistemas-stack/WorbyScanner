unit unProdutoDetalhe;

interface

uses
  System.SysUtils, System.Classes, System.Types,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Layouts, FMX.Objects,
  FMX.Controls.Presentation, FMX.ListBox, FMX.Graphics, FMX.Surfaces;

type
  TfrmProdutoDetalhe = class(TForm)
    ListBox1: TListBox;
    lbTituloCodigo: TListBoxItem;
    lbCodigo: TListBoxItem;
    lbTituloDescricao: TListBoxItem;
    lbDescProduto: TListBoxItem;
    lbTituloUnidade: TListBoxItem;
    lbUnidade: TListBoxItem;
    lbTituloEstoque: TListBoxItem;
    lbQtdeEstoque: TListBoxItem;
    lbTituloReservada: TListBoxItem;
    lbQtdReservada: TListBoxItem;
    imgProduto: TImage;
    Layout1: TLayout;
    Rectangle2: TRectangle;
    imVoltar: TImage;
    lbMensagem: TLabel;
    ltop: TLayout;
    Rectangle1: TRectangle;
    lbMenu: TLabel;
    imgMenu: TImage;
    lbTituloMinima: TListBoxItem;
    lbQtdMinima: TListBoxItem;
    lbTituloMaximo: TListBoxItem;
    lbQtdMaxima: TListBoxItem;
    lbTituloPreco: TListBoxItem;
    lbPreco: TListBoxItem;
    procedure imgVoltarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    procedure Limpar;
    procedure CarregarImagem(const AImagem: TBytes);
  public
    class procedure Exibir(const ACodigo, ADescricao, AUnidade, AQtdEstoque, AQtdReservada, AQtdMinima, AQtdMaxima, APreco: string;
      const AImagem: TBytes);
  end;

var
  frmProdutoDetalhe: TfrmProdutoDetalhe;

implementation

uses
  unSafeArea;

{$R *.fmx}

procedure TfrmProdutoDetalhe.FormShow(Sender: TObject);
begin
  ApplySafeArea(Self);
end;

function IsImageBytes(const B: TBytes): Boolean;
begin
  Result := False;
  if Length(B) < 4 then
    Exit;
  if (B[0] = $FF) and (B[1] = $D8) then
    Exit(True);
  if (B[0] = 137) and (B[1] = 80) and (B[2] = 78) and (B[3] = 71) then
    Exit(True);
  if (B[0] = 71) and (B[1] = 73) and (B[2] = 70) then
    Exit(True);
  if (B[0] = 66) and (B[1] = 77) then
    Exit(True);
end;

procedure TfrmProdutoDetalhe.Limpar;
begin
  lbCodigo.Text := '';
  lbDescProduto.Text := '';
  lbUnidade.Text := '';
  lbQtdeEstoque.Text := '';
  lbQtdReservada.Text := '';
  lbPreco.Text := '';
end;

procedure TfrmProdutoDetalhe.CarregarImagem(const AImagem: TBytes);
var
  Bs: TBytesStream;
  Surf: TBitmapSurface;
begin
  if not Assigned(imgProduto) then
    Exit;

  if (Length(AImagem) = 0) or (not IsImageBytes(AImagem)) then
    Exit;

  Bs := TBytesStream.Create(AImagem);
  Surf := TBitmapSurface.Create;
  try
    Bs.Position := 0;
    if TBitmapCodecManager.LoadFromStream(Bs, Surf) then
      imgProduto.Bitmap.Assign(Surf);
  finally
    Surf.Free;
    Bs.Free;
  end;
end;

procedure TfrmProdutoDetalhe.imgVoltarClick(Sender: TObject);
begin
  Close;
end;

class procedure TfrmProdutoDetalhe.Exibir(const ACodigo, ADescricao, AUnidade, AQtdEstoque, AQtdReservada, AQtdMinima, AQtdMaxima, APreco: string;
  const AImagem: TBytes);
begin
  if not Assigned(frmProdutoDetalhe) then
    Application.CreateForm(TfrmProdutoDetalhe, frmProdutoDetalhe);

  frmProdutoDetalhe.Limpar;
  frmProdutoDetalhe.lbCodigo.Text := ACodigo;
  frmProdutoDetalhe.lbDescProduto.Text := ADescricao;
  frmProdutoDetalhe.lbUnidade.Text := AUnidade;
  frmProdutoDetalhe.lbQtdeEstoque.Text := AQtdEstoque;
  frmProdutoDetalhe.lbQtdReservada.Text := AQtdReservada;
  frmProdutoDetalhe.lbQtdMinima.Text := AQtdMinima;
  frmProdutoDetalhe.lbQtdMaxima.Text := AQtdMaxima;

  frmProdutoDetalhe.lbPreco.Text := APreco;

  frmProdutoDetalhe.CarregarImagem(AImagem);
  frmProdutoDetalhe.Show;
end;

end.
