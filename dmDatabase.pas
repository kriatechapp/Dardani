unit dmDatabase;

interface

uses
  System.SysUtils, System.Classes, Data.DB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.StorageBin, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmDatabase = class(TDataModule)
    FDConn: TFDConnection;
    qryCidade: TFDQuery;
    dsCidade: TDataSource;
    qryCidadao: TFDQuery;
    dsCidadao: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
  private
  public
    procedure OpenDatasets;
  end;

var
  dmDatabase: TdmDatabase;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmDatabase.DataModuleCreate(Sender: TObject);
begin
  // Ajuste do FDConn: já configurado para o caminho solicitado
  FDConn.Params.DriverID := 'FB';
  FDConn.Params.Database := 'C:\\Users\\Programacao\\Desktop\\ProjetoTeste\\Cadastro.FDB';
  FDConn.Params.UserName := 'SYSDBA';
  FDConn.Params.Password := 'masterkey';
  FDConn.Params.Add('CharacterSet=UTF8');

  qryCidade.SQL.Text := 'SELECT ID, NOME, UF, USUARIOCADASTRO, DATAHORACADASTRO, DATAHORAULTIMAALTERACAO FROM CIDADE ORDER BY NOME';
  qryCidade.UpdateOptions.KeyFields := 'ID';
  qryCidade.UpdateOptions.AutoIncFields := 'ID';

  qryCidadao.SQL.Text := 'SELECT ID, NOME, ENDERECO, NUMERO, COMPLEMENTO, BAIRRO, CIDADE, CEP, USUARIOCADASTRO, DATAHORACADASTRO, DATAHORAULTIMAALTERACAO FROM CIDADAO ORDER BY NOME';
  qryCidadao.UpdateOptions.KeyFields := 'ID';
  qryCidadao.UpdateOptions.AutoIncFields := 'ID';
end;

procedure TdmDatabase.OpenDatasets;
begin
  if not FDConn.Connected then
    FDConn.Connected := True;

  if not qryCidade.Active then
    qryCidade.Open;

  if not qryCidadao.Active then
    qryCidadao.Open;
end;

end.
