unit FrmPesquisaCidade;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls;

type
  TFrmPesquisaCidade = class(TForm)
    DBGridPesquisa: TDBGrid;
    edtFiltro: TEdit;
    btnSelecionar: TButton;
    btnFechar: TButton;
    procedure FormShow(Sender: TObject);
    procedure edtFiltroChange(Sender: TObject);
    procedure btnSelecionarClick(Sender: TObject);
  private
  public
    SelectedID: Integer;
  end;

var
  FrmPesquisaCidade: TFrmPesquisaCidade;

implementation

uses dmDatabase;

{$R *.dfm}

procedure TFrmPesquisaCidade.FormShow(Sender: TObject);
begin
  dmDatabase.OpenDatasets;
  DBGridPesquisa.DataSource := dmDatabase.dsCidade;
  SelectedID := -1;
end;

procedure TFrmPesquisaCidade.edtFiltroChange(Sender: TObject);
begin
  if dmDatabase.qryCidade.Active then
  begin
    dmDatabase.qryCidade.Filtered := False;
    if Trim(edtFiltro.Text) <> '' then
    begin
      dmDatabase.qryCidade.Filter := 'NOME CONTAINING ''' + StringReplace(Trim(edtFiltro.Text), '''', '''''', [rfReplaceAll]) + '''';
      dmDatabase.qryCidade.Filtered := True;
    end;
  end;
end;

procedure TFrmPesquisaCidade.btnSelecionarClick(Sender: TObject);
begin
  if not dmDatabase.qryCidade.IsEmpty then
  begin
    SelectedID := dmDatabase.qryCidade.FieldByName('ID').AsInteger;
    ModalResult := mrOk;
  end;
end;

end.
