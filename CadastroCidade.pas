unit CadastroCidade;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls,
  Vcl.Mask, Vcl.DBCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.StorageBin, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids;

type
  TfrmCadastroCidade = class(TForm)
    FDConnection: TFDConnection;
    qryCidade: TFDQuery;
    dsCidade: TDataSource;
    LabelNome: TLabel;
    edtNome: TDBEdit;
    LabelUF: TLabel;
    edtUF: TDBEdit;
    GridCidades: TDBGrid;
    btnNovo: TButton;
    btnEditar: TButton;
    btnExcluir: TButton;
    btnSalvar: TButton;
    btnCancelar: TButton;
    btnPesquisar: TButton;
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
  frmCadastroCidade: TfrmCadastroCidade;

implementation

{$R *.dfm}

procedure TfrmCadastroCidade.AlternarEdicao(Ativo: Boolean);
begin
  edtNome.Enabled := Ativo;
  edtUF.Enabled := Ativo;
  btnSalvar.Enabled := Ativo;
  btnCancelar.Enabled := Ativo;

  btnNovo.Enabled := not Ativo;
  btnEditar.Enabled := not Ativo;
  btnExcluir.Enabled := not Ativo;
end;

procedure TfrmCadastroCidade.btnCancelarClick(Sender: TObject);
begin
  qryCidade.Cancel;
  AlternarEdicao(False);
end;

procedure TfrmCadastroCidade.btnEditarClick(Sender: TObject);
begin
  qryCidade.Edit;
  AlternarEdicao(True);
end;

procedure TfrmCadastroCidade.btnExcluirClick(Sender: TObject);
begin
  if MessageDlg('Deseja excluir a cidade selecionada?', mtConfirmation,
     [mbYes, mbNo], 0) = mrYes then
  begin
    qryCidade.Delete;
    qryCidade.ApplyUpdates(0);
  end;
end;

procedure TfrmCadastroCidade.btnNovoClick(Sender: TObject);
begin
  qryCidade.Append;
  AlternarEdicao(True);
end;

procedure TfrmCadastroCidade.btnSalvarClick(Sender: TObject);
begin
  qryCidade.Post;
  qryCidade.ApplyUpdates(0);
  AlternarEdicao(False);
end;

procedure TfrmCadastroCidade.FormShow(Sender: TObject);
begin
  qryCidade.Open;
  AlternarEdicao(False);
end;

end.
