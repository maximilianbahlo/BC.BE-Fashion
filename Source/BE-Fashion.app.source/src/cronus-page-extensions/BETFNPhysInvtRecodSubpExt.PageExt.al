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
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Size Run"; "BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; "BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("Ident Numbers Type"; "BET FN Identification Nos Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ident Numbers Type.';
            }
            field("EAN-Code"; "BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter("Bin Code")
        {
            field("Shelf No."; "Shelf No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shelf No.';
            }
        }

        addafter("Person Recorded")
        {
            field("Has Error"; "BET FN Has Error")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the line has an error.';
                Editable = false;
            }
            field("Error Text"; "BET FN Error Text")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Error Text.';
                Editable = false;
            }
            field("Loc. Code (Phys. Invt. File)"; "BET FN Loc Code Phys Invt File")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Code.';
                Editable = "BET FN Has Error";
            }
            field("Quantity (Phys. Invt. File)"; "BET FN Quantity Phys Invt File")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Quantity.';
                Editable = "BET FN Has Error";
            }
            field("EAN-Code (Phys. Invt. File)"; "BET FN EAN Code Phys Invt File")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code).';
                Editable = "BET FN Has Error";
            }
            field("Orig. Data (Phys. Invt. File)"; "BET FN Orig Data PhysInvt File")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Origin Data.';
                Editable = "BET FN Has Error";
            }
            field("User Recorded"; "BET FN User Recorded")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the User.';
                Editable = "BET FN Has Error";
            }
            field("Recording Fingerprint"; "BET FN Recording Fingerprint")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Recording Fingerprint.';
                Editable = false;
            }
        }
    }
}
