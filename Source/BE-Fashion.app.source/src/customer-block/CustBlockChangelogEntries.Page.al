page 5232580 "Cust. Block Changelog Entries"
{
    Caption = 'Cust. Block Changelog Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Customer Block Changelog Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                }
                field("Source Type"; "Source Type")
                {
                }
                field("Source Subtype"; "Source Subtype")
                {
                }
                field("Source No."; "Source No.")
                {
                }
                field("Customer No."; "Customer No.")
                {
                }
                field("Bill-To Customer No."; "Bill-To Customer No.")
                {
                }
                field("Old Value"; "Old Value")
                {
                }
                field("New Value"; "New Value")
                {
                }
                field("Changed By User"; "Changed By User")
                {
                }
                field("Changed At Datetime"; "Changed At Datetime")
                {
                }
            }
        }
    }

    actions
    {
    }
}

