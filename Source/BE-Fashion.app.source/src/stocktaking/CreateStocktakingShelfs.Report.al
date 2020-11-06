/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
report 5079386 "Create Stocktaking Shelfs"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Create Stocktaking Shelfs';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Stockt. Shelf Protocol Line"; "Stockt. Shelf Protocol Line")
        {
            DataItemTableView = SORTING("Document No.", "Shelf/Bin No.");

            trigger OnPreDataItem()
            var
                ShelfCode_L: Code[10];
            begin
                StocktakingAreaHeader_GT.Reset();
                StocktakingAreaHeader_GT.Get(StockTakingArea_G);
                StocktakingAreaLines_GT.Reset();
                StocktakingAreaLines_GT.SetRange("Document No.", StockTakingArea_G);
                ShelfCode_L := 'S00000';
                for i_G := 1 to QuanAreas_G do begin
                    StocktakingAreaLines_GT.Reset();
                    StocktakingAreaLines_GT.Init();
                    StocktakingAreaLines_GT."Document No." := StockTakingArea_G;
                    StocktakingAreaLines_GT."Shelf/Bin No." := IncStr(ShelfCode_L);
                    StocktakingAreaLines_GT.Insert();

                    ShelfCode_L := StocktakingAreaLines_GT."Shelf/Bin No.";
                end;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("Quan. Areas"; QuanAreas_G)
                    {
                        ApplicationArea = All;
                        Caption = 'How much Areas do you want to create?';
                        MaxValue = 10000;
                        MinValue = 1;
                        ToolTip = 'How much Areas do you want to create?';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        StocktakingAreaHeader_GT: Record "Stockt. Shelf Protocol Header";
        StocktakingAreaLines_GT: Record "Stockt. Shelf Protocol Line";
        StockTakingArea_G: Code[10];
        QuanAreas_G: Integer;
        i_G: Integer;

    [Scope('OnPrem')]
    procedure GetStockTaking(StockTakingArea_P: Code[10])
    begin
        StockTakingArea_G := StockTakingArea_P;
    end;
}

