object FrmCidadao: TFrmCidadao
  Left = 0
  Top = 0
  Caption = 'Cadastro de Cidadãos'
  ClientHeight = 480
  ClientWidth = 900
  object PanelTop: TPanel
    Align = alTop
    Height = 48
    object LabelTitle: TLabel
      Caption = 'Cadastro de Cidadãos'
      Left = 12
      Top = 12
      Font.Size = 14
    end
  end
  object PanelMain: TPanel
    Align = alClient
    object DBGridCidadao: TDBGrid
      Align = alLeft
      Width = 420
    end
    object PanelEdit: TPanel
      Align = alClient
      Left = 420
      object Label1: TLabel
        Caption = 'Nome'
        Left = 8
        Top = 8
      end
      object DBEditNome: TDBEdit
        Left = 8
        Top = 28
        Width = 420
      end
      object Label2: TLabel
        Caption = 'Endereço'
        Left = 8
        Top = 60
      end
      object DBEditEndereco: TDBEdit
        Left = 8
        Top = 80
        Width = 300
      end
      object Label3: TLabel
        Caption = 'Número'
        Left = 320
        Top = 80
      end
      object DBEditNumero: TDBEdit
        Left = 320
        Top = 100
        Width = 80
      end
      object Label4: TLabel
        Caption = 'Bairro'
        Left = 8
        Top = 130
      end
      object DBEditBairro: TDBEdit
        Left = 8
        Top = 150
        Width = 200
      end
      object Label5: TLabel
        Caption = 'Cidade'
        Left = 8
        Top = 180
      end
      object edtCidadeNome: TEdit
        Left = 8
        Top = 200
        Width = 320
        ReadOnly = True
      end
      object btnPesquisarCidade: TButton
        Caption = '...'
        Left = 336
        Top = 198
        Width = 32
      end
      object Label6: TLabel
        Caption = 'CEP'
        Left = 8
        Top = 240
      end
      object DBEditCEP: TDBEdit
        Left = 8
        Top = 260
        Width = 120
      end
      object DBNavigator1: TDBNavigator
        Left = 8
        Top = 300
      end
    end
  end
end
