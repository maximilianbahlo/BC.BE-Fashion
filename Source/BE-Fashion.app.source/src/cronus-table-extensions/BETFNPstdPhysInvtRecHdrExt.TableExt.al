/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407681 "BET FN Pstd PhysInvtRecHdr Ext" extends "Pstd. Phys. Invt. Record Hdr"
{
    // BEDAV CLI 07.04.16 Prüfung Lagermitarbeiter
    // beterna CLI 21.03.19 Code-Isolierung: - FN-Events OnBeforeErrorIfUserIsNotWhseEmployee_FN eingefügt
    //                                       - FN-Code in COD5079433 ausgelagert
    // beterna CLI 15.05.19 keine Änderungen
    // beterna CLI 24.05.19 Upgrade BC140RTM
    // beterna CLI 31.07.19 Code-Isolierung: - FN-Funktionen in COD5138719 "Pstd. Phys. Invt. Rec. Hdr Fc." ausgelagert:
    //                                                 - FindFirstAllowedRec_FN
    //                                                 - FindNextAllowedRec_FN
    //                                                 - ErrorIfUserIsNotWhseEmployee_FN
    //                                                 - OnBeforeErrorIfUserIsNotWhseEmployee_FN
    // beterna KWE 09.12.2019 - Added OnDelete and OnModify Trigger

    fields
    {
        field(21; "BET FN Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(5079201; "BET FN Total Quantity Recorded"; Decimal)
        {

            CalcFormula = Sum("Phys. Invt. Record Line".Quantity WHERE("Order No." = FIELD("Order No."),
                                                                        "Recording No." = FIELD("Recording No.")));
            Caption = 'Total Qty. Recorded';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079202; "BET FN Import From File"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Import From File';
            Description = 'FN';
            Editable = false;
        }
        field(5079203; "BET FN Shelf Bin No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shelf/Bin No.';
            Description = 'FN';
        }
        field(5079204; "BET FN File Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'File Name';
            Description = 'FN';
            Editable = false;
        }
        field(5079205; "BET FN Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
            Description = 'FN';
            Editable = false;
        }
        field(5079206; "BET FN Error Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Fehlertext';
            Description = 'FN';
        }
        field(5079207; "BET FN Inventory Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Zone';
            Description = 'FN';
        }
        field(5079208; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN';
        }
        field(5079209; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN';
        }
        field(5079210; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN';
        }
        field(5079211; "BET FN Source Line No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Line No.';
            Description = 'FN';
        }
        field(5079212; "BET FN Source Subline No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Subline No.';
            Description = 'FN';
        }
    }

    trigger OnBeforeDelete()
    var
        PostPhysInvtDelete: Codeunit "BET FN Post Phys Invt Delete";
    begin
        PostPhysInvtDelete.IsDocumentDeletionAllowed("BET FN Posting Date");
    end;

    trigger OnBeforeModify()
    var
        PostPhysInvtDelete: Codeunit "BET FN Post Phys Invt Delete";
    begin
        PostPhysInvtDelete.IsDocumentModificationAllowed("BET FN Posting Date");
    end;
}
