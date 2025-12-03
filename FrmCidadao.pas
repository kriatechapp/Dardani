unit FrmCidadao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids,
  Vcl.DBGrids, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls;

type
  TFrmCidadao = class(TForm)
    PanelTop: TPanel;
    LabelTitle: TLabel;
    PanelMain: TPanel;
    DBGridCidadao: TDBGrid;
    PanelEdit: TPanel;
    Label1: TLabel;
    DBEditNome: TDBEdit;
    Label2: TLabel;
    DBEditEndereco: TDBEdit;
    Label3: TLabel;
    DBEditNumero: TDBEdit;
    Label4: TLabel;
    DBEditBairro: TDBEdit;
    Label5: TLabel;
    edtCidadeNome: TEdit;
    btnPesquisarCidade: TButton;
    DBNavigator1: TDBNavigator;
    DBEditCEP: TDBEdit;
    procedure FormShow(Sender: TObject);
    procedure btnPesquisarCidadeClick(Sender: TObject);
  private
    procedure AtualizarNomeCidade;
  public
  end;

var
  FrmCidadao: TFrmCidadao;

implementation

uses dmDatabase, FrmPesquisaCidade;

{$R *.dfm}

procedure TFrmCidadao.AtualizarNomeCidade;
var
  idCidade: Integer;
begin
  if not dmDatabase.qryCidadao.Active then Exit;
  if dmDatabase.qryCidadao.FieldByName('CIDADE').IsNull then
  begin
    edtCidadeNome.Text := '';
    Exit;
  end;
  idCidade := dmDatabase.qryCidadao.FieldByName('CIDADE').AsInteger;
  if dmDatabase.qryCidade.Locate('ID', idCidade, []) then
    edtCidadeNome.Text := dmDatabase.qryCidade.FieldByName('NOME').AsString
  else
    edtCidadeNome.Text := 'Cidade não encontrada';
end;

procedure TFrmCidadao.btnPesquisarCidadeClick(Sender: TObject);
var
  frm: TFrmPesquisaCidade;
  idSelecionado: Integer;
begin
  frm := TFrmPesquisaCidade.Create(Self);
  try
    if frm.ShowModal = mrOk then
    begin
      idSelecionado := frm.SelectedID;
      if idSelecionado > 0 then
      begin
        if not dmDatabase.qryCidadao.State in [dsEdit, dsInsert] then
          dmDatabase.qryCidadao.Edit;
        dmDatabase.qryCidadao.FieldByName('CIDADE').AsInteger := idSelecionado;
        dmDatabase.qryCidadao.Post;
        AtualizarNomeCidade;
      end;
    end;
  finally
    frm.Free;
  end;
end;

procedure TFrmCidadao.FormShow(Sender: TObject);
begin
  dmDatabase.OpenDatasets;
  DBGridCidadao.DataSource := dmDatabase.dsCidadao;
  DBEditNome.DataSource := dmDatabase.dsCidadao; DBEditNome.DataField := 'NOME';
  DBEditEndereco.DataSource := dmDatabase.dsCidadao; DBEditEndereco.DataField := 'ENDERECO';
  DBEditNumero.DataSource := dmDatabase.dsCidadao; DBEditNumero.DataField := 'NUMERO';
  DBEditBairro.DataSource := dmDatabase.dsCidadao; DBEditBairro.DataField := 'BAIRRO';
  DBEditCEP.DataSource := dmDatabase.dsCidadao; DBEditCEP.DataField := 'CEP';
  DBNavigator1.DataSource := dmDatabase.dsCidadao;
  AtualizarNomeCidade;
end;

end.
