pageextension 5079216 "Ship-to Address List" extends "Ship-to Address List"
{
    layout
    {
        addafter("Location Code")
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
    }
}
