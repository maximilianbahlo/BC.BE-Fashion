/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5407736 "BET FN Test Database Activs"
{
    Caption = 'Test DB Activities';
    Editable = false;
    PageType = CardPart;
    ObsoleteState = Pending;
    ObsoleteReason = 'replaced by demo data/performance testing app.';
    ObsoleteTag = '23.0';
    ApplicationArea = All;

#pragma warning disable AL0432

    layout
    {
        area(Content)
        {
            cuegroup("Test Center Purchase")
            {
                Caption = 'Test Center Purchase';

                actions
                {
                    action("Whse. Receipt2")
                    {
                        Caption = 'Whse. Receipt';
                        ToolTip = 'Whse. Receipt.';
                        Image = TileBlue;

                        trigger OnAction()
                        begin
                            Message('TBD');
                        end;
                    }
                }
            }
            cuegroup("Test Center Sales")
            {
                Caption = 'Test Center Sales';

                actions
                {
                    action("Create Sales Orders")
                    {
                        Caption = 'Create Sales Orders';
                        ToolTip = 'Create Sales Orders.';
                        Image = TileRed;

                        trigger OnAction()
                        begin
                            Message('TBD');
                        end;
                    }
                }
            }
            cuegroup("Test Center Inventory / Sales")
            {
                Caption = 'Test Center Inventory / Sales';

                actions
                {
                    action("Post Inventory / Sales")
                    {
                        Caption = 'Post Inventory / Sales';
                        ToolTip = 'Post Inventory / Sales.';
                        Image = TileYellow;

                        trigger OnAction()
                        begin
                            Clear(TestFunctions_GT);
                            TestFunctions_GT.Post_Random_WithRequestPage(true);
                        end;
                    }
                }
            }
        }
    }

    actions
    {
    }

    var
        TestFunctions_GT: Codeunit "BET FN Test Functions";
}

