namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

page 5618870 "Item Distr. Creation Types"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Item Distr. Creation Type";
    Caption = 'Item Distribution Creation Types';
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Repeater)
            {
                field("Matrix Recording Type"; Rec."Matrix Recording Type")
                {
                }
                field("Item Distr. Creation Type"; Rec."Item Distr. Creation Type")
                {
                }
            }
        }

        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = Notes;
                Visible = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(InitializeItemDistributionCreationTypes)
            {
                Caption = 'Initialize Item Distribution Creation Types';
                ApplicationArea = All;
                ToolTip = 'Initialize the item distribution creation types with default values.';
                Image = InsertAccount;

                trigger OnAction()
                begin
                    Rec.InitializeItemDistributionTypes();
                end;
            }
        }

        area(Promoted)
        {
            actionref(InitializeItemDistributionCreationTypes_Ref; InitializeItemDistributionCreationTypes)
            {

            }
        }
    }
}