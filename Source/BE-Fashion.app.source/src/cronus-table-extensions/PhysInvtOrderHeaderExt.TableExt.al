/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407869 "Phys. Invt. Order Header Ext" extends "Phys. Invt. Order Header"
{
    // BEDAV CZ 22.04.15 Geschäftsbuchungsgruppe holen
    // BEDAV CLI 07.04.16 Prüfung Lagermitarbeiter
    // beterna CLI 21.03.19 Code-Isolierung: - FN-Events OnBeforeErrorIfUserIsNotWhseEmployee_FN eingefügt
    //                                       - FN-Code in COD5079433 ausgelagert
    // beterna CLI 15.05.19 keine Änderungen
    // beterna CLI 22.05.19 Upgrade BC140RTM: - FN-Code aus altem Objekt (TAB5005350) ³bernommen
    // beterna CLI 01.08.19 Code-Isolierung: - FN-Funktionen in COD5138724 "Phys. Invt. Order Header Func." ausgelagert, Funktionsaufrufe angepasst:
    //                                               - FindFirstAllowedRec_FN
    //                                               - FindNextAllowedRec_FN
    //                                               - ErrorIfUserIsNotWhseEmployee_FN
    //                                       - Fkt. "OnBeforeErrorIfUserIsNotWhseEmployee_FN" aufgrund Nichtverwendung gelöscht

    fields
    {
        field(5079200; "Created by Phys. Inv. Mgt."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created by Phys. Inv. Mgt.';
            Description = 'FN';
            Editable = false;
        }
        field(5079201; "Blocked for pst. Doc 5079201"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Difference Amount';
            Description = 'FN';
            Enabled = false;
        }
        field(5079202; "Blocked for pst. Doc 5079202"; Integer)
        {

            Caption = 'No. of Invoices';
            Description = 'FN';
            Editable = false;
            Enabled = false;
            FieldClass = FlowField;
        }
        field(5079203; "Blocked for pst. Doc 5079203"; Integer)
        {

            Caption = 'No. of Pst. Invoices';
            Description = 'FN';
            Editable = false;
            Enabled = false;
            FieldClass = FlowField;
        }
        field(5079204; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN';
            Editable = false;
        }
        field(5079205; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN';
            Editable = false;
        }
        field(5079206; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN';
            Editable = false;
        }
    }
}
