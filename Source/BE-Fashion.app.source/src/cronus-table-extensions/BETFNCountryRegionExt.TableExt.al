/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407850 "BET FN Country Region Ext" extends "Country/Region"
{
    // beterna ROP 29.06.18  #1139, Field 5079201
    // beterna CLI 22.05.19 Upgrade BC140RTM: - FN-Feld 5079200 ISO Code gel÷scht da bereits vorhanden (#4)
    // beterna KWE 07.08.2019 - ISO Code - OnValidate(), Reference Size - OnValidate() in COD5407634 ausgelagert

    fields
    {
        field(5079201; "BET FN Reference Size"; Boolean)
        {
            Caption = 'Reference Size';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the Reference Size.';
        }
    }
}
