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
            cuegroup("Testcenter Einkauf")
            {
                Caption = 'Test Center Purchase';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - cuegroup will be replaced by new cuegroup Test Center Purchase';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                actions
                {
                    action("Whse. Receipt")
                    {
                        Caption = 'Whse. Receipt';
                        ToolTip = 'Whse. Receipt.';
                        Image = TileBlue;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Whse. Receipt2';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;

                        trigger OnAction()
                        begin
                            Message('TBD');
                        end;
                    }
                }
            }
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
            cuegroup("Testcenter Verkauf")
            {
                Caption = 'Test Center Sales';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - cuegroup will be replaced by new cuegroup Test Center Sales';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;

                actions
                {
                    action("Aufträge erstellen")
                    {
                        Caption = 'Create Sales Orders';
                        ToolTip = 'Create Sales Orders';
                        Image = TileRed;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Create Sales Orders';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;

                        trigger OnAction()
                        begin
                            Message('TBD');
                        end;
                    }
                    // action("WEB Auftrag")
                    // {
                    //    ApplicationArea = All;
                    //     Caption = 'WEB Auftrag';
                    // Tooltip = 'WEB Auftrag';
                    //     // RunObject = Page Page5407820;
                    // }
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
            cuegroup("Testcenter Bestand / Verkäufe")
            {
                Caption = 'Test Center Inventory / Sales';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - cuegroup will be replaced by new cuegroup Test Center Inventory / Sales';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;

                actions
                {
                    action("Bestand / Abverkäufe buchen")
                    {
                        Caption = 'Post Inventory / Sales';
                        ToolTip = 'Post Inventory / Sales';
                        Image = TileYellow;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Post Inventory / Sales';
                        ObsoleteTag = '21.4';
                        Visible = false;
                        Enabled = false;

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

