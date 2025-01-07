/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407869 "BET FN Phys Invt Ord Hdr Ext" extends "Phys. Invt. Order Header"
{
    //                                       - FN-Code in COD5079433 ausgelagert
    //                                               - FindFirstAllowedRec_FN
    //                                               - FindNextAllowedRec_FN
    //                                               - ErrorIfUserIsNotWhseEmployee_FN
    //                                       - Fkt. "OnBeforeErrorIfUserIsNotWhseEmployee_FN" aufgrund Nichtverwendung gelöscht

    fields
    {
        field(5079200; "BET FN Crtd By Phys Invt Mgt"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created by Phys. Inv. Mgt.';
            Editable = false;
        }
        field(5079201; "BET FN Blkd Pstd Doc 5079201"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Difference Amount';
            Enabled = false;
        }
        field(5079202; "BET FN Blkd Pstd Doc 5079202"; Integer)
        {
            Caption = 'No. of Invoices';
            Editable = false;
            Enabled = false;
            CalcFormula = count("Purchase Header" where("Document Type" = const(Invoice)));
            FieldClass = FlowField;
        }
        field(5079203; "BET FN Blkd Pstd Doc 5079203"; Integer)
        {
            Caption = 'No. of Pst. Invoices';
            Editable = false;
            Enabled = false;
            CalcFormula = count("Purch. Inv. Header");
            FieldClass = FlowField;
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
}
