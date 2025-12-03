unit FrmCidade;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids,
  Vcl.DBGrids, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls;

type
  TFrmCidade = class(TForm)
    PanelTop: TPanel;
    LabelTitle: TLabel;
    PanelMain: TPanel;
    DBGridCidade: TDBGrid;
    PanelEdit: TPanel;
    Label1: TLabel;
    DBEditNome: TDBEdit;
    Label2: TLabel;
    DBEditUF: TDBEdit;
    DBNavigator1: TDBNavigator;
    btnNovo: TButton;
    btnEditar: TButton;
    btnExcluir: TButton;
    btnSalvar: TButton;
    btnCancelar: TButton;
    procedure FormShow(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    procedure AlternarEdicao(Ativo: Boolean);
  public
  end;

var
  FrmCidade: TFrmCidade;

implementation

uses dmDatabase;

{$R *.dfm}

procedure TFrmCidade.AlternarEdicao(Ativo: Boolean);
begin
  DBEditNome.Enabled := Ativo;
  DBEditUF.Enabled := Ativo;
  btnSalvar.Enabled := Ativo;
  btnCancelar.Enabled := Ativo;

  btnNovo.Enabled := not Ativo;
  btnEditar.Enabled := not Ativo;
  btnExcluir.Enabled := not Ativo;
end;

procedure TFrmCidade.btnCancelarClick(Sender: TObject);
begin
  dmDatabase.qryCidade.Cancel;
  AlternarEdicao(False);
end;

procedure TFrmCidade.btnEditarClick(Sender: TObject);
begin
  dmDatabase.qryCidade.Edit;
  AlternarEdicao(True);
end;

procedure TFrmCidade.btnExcluirClick(Sender: TObject);
begin
  if MessageDlg('Deseja excluir a cidade selecionada?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    dmDatabase.qryCidade.Delete;
    dmDatabase.qryCidade.ApplyUpdates(0);
  end;
end;

procedure TFrmCidade.btnNovoClick(Sender: TObject);
begin
  dmDatabase.qryCidade.Append;
  AlternarEdicao(True);
end;

procedure TFrmCidade.btnSalvarClick(Sender: TObject);
begin
  dmDatabase.qryCidade.Post;
  dmDatabase.qryCidade.ApplyUpdates(0);
  AlternarEdicao(False);
end;

procedure TFrmCidade.FormShow(Sender: TObject);
begin
  dmDatabase.OpenDatasets;
  DBGridCidade.DataSource := dmDatabase.dsCidade;
  DBEditNome.DataSource := dmDatabase.dsCidade; DBEditNome.DataField := 'NOME';
  DBEditUF.DataSource := dmDatabase.dsCidade; DBEditUF.DataField := 'UF';
  DBNavigator1.DataSource := dmDatabase.dsCidade;
  AlternarEdicao(False);
end;

end.
