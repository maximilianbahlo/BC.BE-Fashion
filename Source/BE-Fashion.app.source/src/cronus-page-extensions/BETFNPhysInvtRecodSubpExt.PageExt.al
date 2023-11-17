/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407725 "BET FN Phys InvtRecod Subp Ext" extends "Phys. Invt. Recording Subform"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
            field("BET FN Identification Nos Type"; Rec."BET FN Identification Nos Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ident Numbers Type.';
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the EAN Code.';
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
                ToolTip = 'Specifies if the line has an error.';
                Editable = false;
            }
            field("BET FN Error Text"; Rec."BET FN Error Text")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Error Text.';
                Editable = false;
            }
            field("BET FN Loc Code Phys Invt File"; Rec."BET FN Loc Code Phys Invt File")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Location Code.';
                Editable = Rec."BET FN Has Error";
            }
            field("BET FN Quantity Phys Invt File"; Rec."BET FN Quantity Phys Invt File")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Quantity.';
                Editable = Rec."BET FN Has Error";
            }
            field("BET FN EAN Code Phys Invt File"; Rec."BET FN EAN Code Phys Invt File")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the EAN-Code.';
                Editable = Rec."BET FN Has Error";
            }
            field("BET FN Orig Data PhysInvt File"; Rec."BET FN Orig Data PhysInvt File")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Origin Data.';
                Editable = Rec."BET FN Has Error";
            }
            field("BET FN User Recorded"; Rec."BET FN User Recorded")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the User.';
                Editable = Rec."BET FN Has Error";
            }
            field("BET FN Recording Fingerprint"; Rec."BET FN Recording Fingerprint")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Recording Fingerprint.';
                Editable = false;
            }
        }
    }
}
