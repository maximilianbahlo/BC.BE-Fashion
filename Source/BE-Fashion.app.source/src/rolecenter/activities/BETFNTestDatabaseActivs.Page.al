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
                Caption = 'Testcenter Einkauf';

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
                Caption = 'Testcenter Verkauf';

                actions
                {
                    action("Aufträge erstellen")
                    {
                        ApplicationArea = All;
                        Caption = 'Aufträge erstellen';
                        Tooltip = 'Aufträge erstellen';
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
                Caption = 'Testcenter Bestand / Verkäufe';

                actions
                {
                    action("Bestand / Abverkäufe buchen")
                    {
                        ApplicationArea = All;
                        Caption = 'Bestand / Abverkäufe buchen';
                        Tooltip = 'Bestand / Abverkäufe buchen';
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

