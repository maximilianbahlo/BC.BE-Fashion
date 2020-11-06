/// <summary>
/// [customer-block]
/// Modules: 
/// </summary>
page 5232580 "Cust. Block Changelog Entries"
{
    ApplicationArea = All;
    UsageCategory = Administration;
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source Subtype"; "Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Customer No."; "Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                }
                field("Bill-To Customer No."; "Bill-To Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-To Customer No.';
                }
                field("Old Value"; "Old Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Old Value.';
                }
                field("New Value"; "New Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Value.';
                }
                field("Changed By User"; "Changed By User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the changing user.';
                }
                field("Changed At Datetime"; "Changed At Datetime")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the changing timestamp.';
                }
            }
        }
    }

    actions
    {
    }
}

