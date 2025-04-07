/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079299 "BET FN Pstd PhysInvtOrdHdr Ext" extends "Pstd. Phys. Invt. Order Hdr"
{
    //                                       - FN-Code in COD5079433 ausgelagert
    //                                           - FindFirstAllowedRec_FN
    //                                           - FindNextAllowedRec_FN
    //                                           - ErrorIfUserIsNotWhseEmployee_FN
    //                                           - OnBeforeErrorIfUserIsNotWhseEmployee_FN

    fields
    {
        field(5079200; "BET FN Crtd By Phys Invt Mgt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created by Phys. Inv. Mgt.';
            Editable = false;
        }
        field(5079201; "BET FN Difference Value"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Difference Value';
        }
        field(5079204; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(5079205; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(5079206; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
    }

    trigger OnBeforeDelete()
    var
        PostPhysInvtDelete: Codeunit "BET FN Post Phys Invt Delete";
    begin
        PostPhysInvtDelete.IsDocumentDeletionAllowed("Posting Date");
    end;
}
