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
        area(Content)
        {
            repeater(Control5079204)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ToolTip = 'Specifies the Customer No.';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ToolTip = 'Specifies the Customer Name.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ToolTip = 'Specifies the Outstanding Quantity.';
                }
                field("Outstanding Amount"; Rec."Outstanding Amount")
                {
                    ToolTip = 'Specifies the Outstanding Amount.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Customer)
            {
                Caption = 'Customer';
                action(OpenCard)
                {
                    Caption = 'Card';
                    ToolTip = 'Card';
                    Image = View;
                    RunObject = page "Customer Card";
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

    /// <summary>
    /// DeleteTempTable.
    /// </summary>
    procedure DeleteTempTable()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        CurrPage.Update(false);
    end;

    /// <summary>
    /// CallTempTableCreation.
    /// </summary>
    /// <param name="SearchTable_PT">VAR Record "BET FN Item Search".</param>
    procedure CallTempTableCreation(var SearchTable_PT: Record "BET FN Item Search")
    var
        BETFNItemSearchMgt: Codeunit "BET FN Item Search Mgt.";
    begin
        BETFNItemSearchMgt.GetCustomers(SearchTable_PT, Rec);
    end;
}

