/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407871 "BET FN Phys Invt Rec Hdr Ext" extends "Phys. Invt. Record Header"
{
    // BEDAV USC 27.10.15 Anpassung an neues Farbdatenmodell
    // BEDAV RB 26.01.15 Neue Felder eingefügt für BE.Mobile Standard Inventur
    // BEDAV CLI 07.04.16 Prüfung Lagermitarbeiter
    // beterna DAN 28.09.17 Anpassung für Identnummern
    // beterna CLI 21.03.19 Code-Isolierung: - FN-Events OnBeforeErrorIfUserIsNotWhseEmployee_FN eingefügt
    //                                       - FN-Code in COD5079433 ausgelagert
    // beterna CLI 15.05.19 keine Änderungen
    // beterna CLI 22.05.19 Upgrade BC140RTM: - FN-Code aus altem Objekt (TAB5005352) ³bernommen
    // beterna CLI 23.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt
    // beterna CLI 01.08.19 Code-Isolierung: - FN-Funktionen in COD5138722 "Phys. Invt. Record Header Func" ausgelagert, Funktionsaufrufe angepasst:
    //                                               - FindFirstAllowedRec_FN
    //                                               - FindNextAllowedRec_FN
    //                                               - ErrorIfUserIsNotWhseEmployee_FN
    //                                               - GetLastScannInformation_FN
    //                                       - Funktion OnBeforeErrorIfUserIsNotWhseEmployee_FN aufgrund Nichtverwendung gelöscht

    fields
    {
        field(5079200; "BET FN Person Responsible Name"; Text[30])
        {

            CalcFormula = lookup(Employee."Last Name" where("No." = field("Person Responsible")));
            Caption = 'Person Responsible Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079201; "BET FN Total Quantity Recorded"; Decimal)
        {

            CalcFormula = sum("Phys. Invt. Record Line".Quantity where("Order No." = field("Order No."),
                                                                        "Recording No." = field("Recording No.")));
            Caption = 'Total Qty. Recorded';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079202; "BET FN Import From File"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Import From File';
            Editable = false;
        }
        field(5079203; "BET FN Shelf Bin No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shelf/Bin No.';
        }
        field(5079204; "BET FN File Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'File Name';
            Editable = false;
        }
        field(5079205; "BET FN Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
            Editable = false;
        }
        field(5079206; "BET FN Error Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Fehlertext';
        }
        field(5079207; "BET FN Inventory Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Zone';
            ToolTip = 'Specifies the Inventory Zone.';
        }
        field(5079208; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            ToolTip = 'Specifies the Source Type.';
        }
        field(5079209; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(5079210; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            ToolTip = 'Specifies the Source No.';
        }
        field(5079211; "BET FN Source Line No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Line No.';
        }
        field(5079212; "BET FN Source Subline No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Subline No.';
        }
        #region FN BEM
        field(5407890; "BET FN Is Cancel Recording"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is CancelRecording';
            ToolTip = 'Specifies if the Recording is used for Canceling.';
        }
        field(5407891; "BET FN Canceled By Rcdg No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancelled by Recording No.';
            ToolTip = 'Specifies the Recording No. that has cancelled the document.';
        }
        field(5407892; "BET FN User Recorded"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Recorded By';
            ToolTip = 'Specifies the User.';
        }
        field(5407893; "BET FN Total Quantity MDE"; Integer)
        {

            CalcFormula = count("Phys. Invt. Record Line" where("Order No." = field("Order No."),
                                                                 "Recording No." = field("Recording No.")));
            Caption = 'No. of Lines';
            FieldClass = FlowField;
            Editable = false;
            ToolTip = 'Specifies the total quantity.';
        }
        field(5407894; "BET FN MDE Recording Completed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'MDE Recording completed';
            ToolTip = 'Specifies if the MDE Recording is completed.';
        }
        #endregion FN BEM
    }

    keys
    {

        key("BET FN Key3"; "BET FN Source No", "BET FN Source Subtype", "BET FN Source Type")
        {
        }
    }

}
