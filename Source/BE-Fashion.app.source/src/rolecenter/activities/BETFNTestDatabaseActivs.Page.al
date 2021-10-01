/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5407736 "BET FN Test Database Activs"
{
    Caption = 'Test DB Activities';
    Editable = false;
    PageType = CardPart;

    layout
    {
        area(content)
        {
            cuegroup("Testcenter Einkauf")
            {
                Caption = 'Test Center Purchase';

                actions
                {
                    action("Whse. Receipt")
                    {
                        ApplicationArea = All;
                        Caption = 'Whse. Receipt';
                        Tooltip = 'Whse. Receipt';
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

                actions
                {
                    action("Aufträge erstellen")
                    {
                        ApplicationArea = All;
                        Caption = 'Create Sales Orders';
                        Tooltip = 'Create Sales Orders';
                        Image = TileRed;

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
            cuegroup("Testcenter Bestand / Verkäufe")
            {
                Caption = 'Test Center Inventory / Sales';

                actions
                {
                    action("Bestand / Abverkäufe buchen")
                    {
                        ApplicationArea = All;
                        Caption = 'Post Inventory / Sales';
                        Tooltip = 'Post Inventory / Sales';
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

