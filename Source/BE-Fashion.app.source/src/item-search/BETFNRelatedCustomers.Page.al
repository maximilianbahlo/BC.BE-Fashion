/// <summary>
/// [item-search]
/// Modules: 
/// </summary>
page 5407524 "BET FN Related Customers"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Related Customers';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Related Customers Buf";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Control5079204)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Name.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                }
                field("Outstanding Amount"; Rec."Outstanding Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Amount.';
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Customer)
            {
                Caption = 'Customer';
                action(OpenCard)
                {
                    ApplicationArea = All;
                    Caption = 'Card';
                    Tooltip = 'Card';
                    Image = View;
                    RunObject = Page "Customer Card";
                    RunPageLink = "No." = field("Customer No.");
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(OpenCard_Promoted; OpenCard)
                {
                }
            }
        }
    }

    procedure DeleteTempTable()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        CurrPage.Update(false);
    end;

    procedure CallTempTableCreation(var SearchTable_PT: Record "BET FN Item Search")
    var
        BETFNItemSearchMgt: Codeunit "BET FN Item Search Mgt.";
    begin
        BETFNItemSearchMgt.GetCustomers(SearchTable_PT, Rec);
    end;
}

