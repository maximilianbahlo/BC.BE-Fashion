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
            field(Colour; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("Ident Numbers Type"; Rec."BET FN Identification Nos Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ident Numbers Type.';
            }
            field("EAN-Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter("Bin Code")
        {
            field("Shelf No."; Rec."Shelf No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shelf No.';
            }
        }

        addafter("Person Recorded")
        {
            field("Has Error"; Rec."BET FN Has Error")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the line has an error.';
                Editable = false;
            }
            field("Error Text"; Rec."BET FN Error Text")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Error Text.';
                Editable = false;
            }
            field("Loc. Code (Phys. Invt. File)"; Rec."BET FN Loc Code Phys Invt File")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Code.';
                Editable = Rec."BET FN Has Error";
            }
            field("Quantity (Phys. Invt. File)"; Rec."BET FN Quantity Phys Invt File")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Quantity.';
                Editable = Rec."BET FN Has Error";
            }
            field("EAN-Code (Phys. Invt. File)"; Rec."BET FN EAN Code Phys Invt File")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code).';
                Editable = Rec."BET FN Has Error";
            }
            field("Orig. Data (Phys. Invt. File)"; Rec."BET FN Orig Data PhysInvt File")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Origin Data.';
                Editable = Rec."BET FN Has Error";
            }
            field("User Recorded"; Rec."BET FN User Recorded")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the User.';
                Editable = Rec."BET FN Has Error";
            }
            field("Recording Fingerprint"; Rec."BET FN Recording Fingerprint")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Recording Fingerprint.';
                Editable = false;
            }
        }
    }
}
