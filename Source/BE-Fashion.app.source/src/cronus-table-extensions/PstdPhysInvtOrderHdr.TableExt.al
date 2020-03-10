tableextension 5079299 "Pstd. Phys. Invt. Ord. Hdr Ext" extends "Pstd. Phys. Invt. Order Hdr"
{
    // BEDAV SF 29.03.15 Merge
    // BEDAV CLI 07.04.16 Prüfung Lagermitarbeiter
    // beterna CLI 21.03.19 Code-Isolierung: - FN-Events OnBeforeErrorIfUserIsNotWhseEmployee_FN eingefügt
    //                                       - FN-Code in COD5079433 ausgelagert
    // beterna CLI 15.05.19 keine Änderungen
    // beterna CLI 24.05.19 Upgrade BC140RTM
    // beterna CLI 31.07.19 Code-Isolierung: FN-Funktionen in COD5138720 "Pstd.Phys.Invt.Order.Hdr. Func" ausgelagert:
    //                                           - FindFirstAllowedRec_FN
    //                                           - FindNextAllowedRec_FN
    //                                           - ErrorIfUserIsNotWhseEmployee_FN
    //                                           - OnBeforeErrorIfUserIsNotWhseEmployee_FN
    // beterna KWE 10.12.2019 - OnDelete um IsDocumentDeletionAllowed erweitert

    fields
    {
        field(5079200; "Created by Phys. Inv. Mgt."; Boolean)
        {
            Caption = 'Created by Phys. Inv. Mgt.';
            Editable = false;
        }
        field(5079201; "Difference Value"; Decimal)
        {
            BlankZero = true;
            Caption = 'Difference Value';
        }
        field(5079204; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
        }
        field(5079205; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            Editable = false;
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
        }
        field(5079206; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
        }
    }

    trigger OnBeforeDelete()
    var
        PostPhysInvtDelete: Codeunit "PostPhysInvt-Delete";
    begin
        PostPhysInvtDelete.IsDocumentDeletionAllowed("Posting Date");
    end;
}
