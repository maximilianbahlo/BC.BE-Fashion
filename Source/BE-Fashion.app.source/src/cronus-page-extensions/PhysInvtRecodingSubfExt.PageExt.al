/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407725 "Phys. Invt. Recoding Subf. Ext" extends "Phys. Invt. Recording Subform"
{
    layout
    {
        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("Ident Numbers Type"; "Ident Numbers Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ident Numbers Type.';
            }
            field("EAN-Code"; "EAN-Code")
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
            field("Has Error"; "Has Error")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the line has an error.';
                Editable = false;
            }
            field("Error Text"; "Error Text")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Error Text.';
                Editable = false;
            }
            field("Loc. Code (Phys. Invt. File)"; "Loc. Code (Phys. Invt. File)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Code.';
                Editable = "Has Error";
            }
            field("Quantity (Phys. Invt. File)"; "Quantity (Phys. Invt. File)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Quantity.';
                Editable = "Has Error";
            }
            field("EAN-Code (Phys. Invt. File)"; "EAN-Code (Phys. Invt. File)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code).';
                Editable = "Has Error";
            }
            field("Orig. Data (Phys. Invt. File)"; "Orig. Data (Phys. Invt. File)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Origin Data.';
                Editable = "Has Error";
            }
            field("User Recorded"; "User Recorded")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the User.';
                Editable = "Has Error";
            }
            field("Recording Fingerprint"; "Recording Fingerprint")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Recording Fingerprint.';
                Editable = false;
            }
        }
    }
}
