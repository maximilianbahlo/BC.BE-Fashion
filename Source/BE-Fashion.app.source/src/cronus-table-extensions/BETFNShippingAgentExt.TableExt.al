/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232679 "BET FN Shipping Agent Ext" extends "Shipping Agent"
{
    // Fashion SAL
    // 
    // BEDAV THK 10.02.16 - Verwendung prüfen vor dem Löschen
    // BEDAV BSF 31.03.16 - neues Feld "Interface Type"
    // BEDAV BSF 02.05.17 - neue Option "Interface Type"::"DHL Versenden"
    // beterna YB 28.08.17 - neue Option "Interface Type"::"Post CH"
    // beterna bsf 01.10.2018 - neue Option "Interface Type"::"DHL Express"
    // beterna KWE 08.08.2019 - OnDelete() FN-Code in COD5407638 ausgelagert

    fields
    {
        field(5079206; "BET FN Resource No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Resource No.';
            TableRelation = Resource;
        }
        #region [shipping-agent-label]
        field(5079207; "BET FN Interface Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Interface Type';
            OptionCaption = ' ,DHL Intraship,DPD Cloud,UPS,GLS,Core DPD,DHL Versenden,Post CH,DHL Express';
            OptionMembers = " ","DHL Intraship","DPD Cloud",UPS,GLS,"Core DPD","DHL Versenden","Post CH","DHL Express";
        }
        #endregion [shipping-agent-label]
    }
}
