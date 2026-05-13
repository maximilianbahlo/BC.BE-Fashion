/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407725 "BET FN Phys InvtRecod Subp Ext" extends "Phys. Invt. Recording Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("BET FN Item No. 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN Identification Nos Type"; Rec."BET FN Identification Nos Type")
            {
                ApplicationArea = All;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by BET FN Ident Nos Type Enum field to support extensibility';
                ObsoleteTag = '27.0';
            }
            field("BET FN Ident Nos Type Enum"; Rec."BET FN Ident Nos Type Enum")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
                Visible = false;
            }
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
            }
        }

        addafter("Bin Code")
        {
            field("BET FN Shelf No."; Rec."Shelf No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shelf No.';
            }
        }

        addafter("Person Recorded")
        {
            field("BET FN Has Error"; Rec."BET FN Has Error")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Error Text"; Rec."BET FN Error Text")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Loc Code Phys Invt File"; Rec."BET FN Loc Code Phys Invt File")
            {
                ApplicationArea = All;
                Editable = Rec."BET FN Has Error";
            }
            field("BET FN Quantity Phys Invt File"; Rec."BET FN Quantity Phys Invt File")
            {
                ApplicationArea = All;
                Editable = Rec."BET FN Has Error";
            }
            field("BET FN EAN Code Phys Invt File"; Rec."BET FN EAN Code Phys Invt File")
            {
                ApplicationArea = All;
                Editable = Rec."BET FN Has Error";
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code Phys Inv File, switch to the new field immediately';
                ObsoleteTag = '26.3';
            }
            field("BET FN GTIN Code Phys Inv File"; Rec."BET FN GTIN Code Phys Inv File")
            {
                ApplicationArea = All;
                Editable = Rec."BET FN Has Error";
            }
            field("BET FN Orig Data PhysInvt File"; Rec."BET FN Orig Data PhysInvt File")
            {
                ApplicationArea = All;
                Editable = Rec."BET FN Has Error";
            }
            field("BET FN User Recorded"; Rec."BET FN User Recorded")
            {
                ApplicationArea = All;
                Editable = Rec."BET FN Has Error";
            }
            field("BET FN Recording Fingerprint"; Rec."BET FN Recording Fingerprint")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
}
