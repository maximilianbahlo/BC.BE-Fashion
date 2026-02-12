/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
report 5079386 "BET FN Create Stock Shlfs"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Create Stocktaking Shelfs';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata "BET FN Stock Shlf Prot Hdr" = r,
                      tabledata "BET FN Stock Shlf Prot Ln" = ri;

    dataset
    {
        dataitem("Stockt. Shelf Protocol Line"; "BET FN Stock Shlf Prot Ln")
        {
            DataItemTableView = sorting("Document No.", "Shelf/Bin No.");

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
            area(Content)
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
        StocktakingAreaHeader_GT: Record "BET FN Stock Shlf Prot Hdr";
        StocktakingAreaLines_GT: Record "BET FN Stock Shlf Prot Ln";
        StockTakingArea_G: Code[10];
        i_G: Integer;
        QuanAreas_G: Integer;

    procedure GetStockTaking(StockTakingArea_P: Code[10])
    begin
        StockTakingArea_G := StockTakingArea_P;
    end;
}

