/// <summary>
/// 
/// Modules: [cronus-table-extensions]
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
            ToolTip = 'Specifies the Resource No.';
        }
        #region [shipping-agent-label]
#pragma warning disable AL0432
        field(5079207; "BET FN Interface Type"; Enum "BET FN Shipping Agent")
        {
            DataClassification = CustomerContent;
            Caption = 'Interface Type';
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed';
            ObsoleteTag = '23.0';
        }
#pragma warning restore AL0432
        #endregion [shipping-agent-label]
    }
}
