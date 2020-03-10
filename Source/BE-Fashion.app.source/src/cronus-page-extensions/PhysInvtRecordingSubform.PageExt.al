pageextension 5407725 "Phys. Invt. Recoding Subf. Ext" extends "Phys. Invt. Recording Subform"
{
    layout
    {
        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
            }
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
            field("Ident Numbers Type"; "Ident Numbers Type")
            {
            }
            field("EAN-Code"; "EAN-Code")
            {
            }
        }

        addafter("Bin Code")
        {
            field("Shelf No."; "Shelf No.")
            {
            }
        }

        addafter("Person Recorded")
        {
            field("Has Error"; "Has Error")
            {
                Editable = false;
            }
            field("Error Text"; "Error Text")
            {
                Editable = false;
            }
            field("Loc. Code (Phys. Invt. File)"; "Loc. Code (Phys. Invt. File)")
            {
                Editable = "Has Error";
            }
            field("Quantity (Phys. Invt. File)"; "Quantity (Phys. Invt. File)")
            {
                Editable = "Has Error";
            }
            field("EAN-Code (Phys. Invt. File)"; "EAN-Code (Phys. Invt. File)")
            {
                Editable = "Has Error";
            }
            field("Orig. Data (Phys. Invt. File)"; "Orig. Data (Phys. Invt. File)")
            {
                Editable = "Has Error";
            }
            field("User Recorded"; "User Recorded")
            {
                Editable = "Has Error";
            }
            field("Recording Fingerprint"; "Recording Fingerprint")
            {
                Editable = false;
            }
        }
    }
}
