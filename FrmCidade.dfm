object FrmCidade: TFrmCidade
  Left = 0
  Top = 0
  Caption = 'Cadastro de Cidades'
  ClientHeight = 400
  ClientWidth = 700
  object PanelTop: TPanel
    Align = alTop
    Height = 48
    object LabelTitle: TLabel
      Caption = 'Cadastro de Cidades'
      Left = 12
      Top = 12
      Font.Size = 14
    end
  end
  object PanelMain: TPanel
    Align = alClient
    object DBGridCidade: TDBGrid
      Align = alLeft
      Width = 360
    end
    object PanelEdit: TPanel
      Align = alClient
      Left = 360
      object Label1: TLabel
        Caption = 'Nome'
        Left = 12
        Top = 24
      end
      object DBEditNome: TDBEdit
        Left = 12
        Top = 44
        Width = 300
      end
      object Label2: TLabel
        Caption = 'UF'
        Left = 12
        Top = 80
      end
      object DBEditUF: TDBEdit
        Left = 12
        Top = 100
        Width = 60
      end
      object DBNavigator1: TDBNavigator
        Left = 12
        Top = 140
      end
      object btnNovo: TButton
        Caption = 'Novo'
        Left = 12
        Top = 180
      end
      object btnEditar: TButton
        Caption = 'Editar'
        Left = 92
        Top = 180
      end
      object btnExcluir: TButton
        Caption = 'Excluir'
        Left = 172
        Top = 180
      end
      object btnSalvar: TButton
        Caption = 'Salvar'
        Left = 252
        Top = 180
      end
      object btnCancelar: TButton
        Caption = 'Cancelar'
        Left = 332
        Top = 180
      end
    end
  end
end
