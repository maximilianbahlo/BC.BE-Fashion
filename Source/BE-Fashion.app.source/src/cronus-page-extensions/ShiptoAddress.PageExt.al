pageextension 5079215 "Ship-to Address Ext" extends "Ship-to Address"
{
    layout
    {
        addafter(Name)
        {
            field("Name 2"; "Name 2")
            {
            }
        }

        addafter("Last Date Modified")
        {
            field("Distribution Center"; "Distribution Center")
            {
            }
            field("Source Ship-to-Addr. Cust. No."; "Source Ship-to-Addr. Cust. No.")
            {
                Editable = false;
            }
            field("Source Ship-to Code"; "Source Ship-to Code")
            {
                Editable = false;
            }
        }

        addafter(General)
        {
            group(EDI)
            {
                Caption = 'EDI';
                field("No. of GLN"; "No. of GLN")
                {
                }
            }
        }
    }
}
