object dmDatabase: TdmDatabase
  OldCreateOrder = False
  Left = 192
  Top = 102
  Caption = 'dmDatabase'
  DataModuleStyle = dsDesign
  object FDConn: TFDConnection
    Params.Strings = (
      'DriverID=FB'
      'Database=C:\Users\Programacao\Desktop\ProjetoTeste\Cadastro.FDB'
      'User_Name=SYSDBA'
      'Password=masterkey'
      'CharacterSet=UTF8')
  end
  object qryCidade: TFDQuery
    Active = False
  end
  object dsCidade: TDataSource
  end
  object qryCidadao: TFDQuery
    Active = False
  end
  object dsCidadao: TDataSource
  end
end
