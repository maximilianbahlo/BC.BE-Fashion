page 5594063 "BET FN Whse. Cockpit Statistic"
{
    Caption = 'Whse. Cockpit Statistics';
    Editable = false;
    PageType = CardPart;

    layout
    {
        area(content)
        {
            group(Login)
            {
                Caption = 'Login';
                field(USERID; UserId())
                {
                    ApplicationArea = All;
                    Caption = 'User';
                    ToolTip = 'Specifies the User.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = true;
                }
                field(WORKDATE; WorkDate())
                {
                    ApplicationArea = All;
                    Caption = 'Date';
                    ToolTip = 'Specifies the Date.';
                    Editable = false;
                }
                field(TIME; Time())
                {
                    ApplicationArea = All;
                    Caption = 'Time';
                    ToolTip = 'Specifies the Time.';
                    Editable = false;
                }
            }
            group(Warehouse)
            {
                Caption = 'Warehouse';
                field(LoadFactor_G2; LoadFactor_G)
                {
                    ApplicationArea = All;
                    Caption = 'Bin Load';
                    ToolTip = 'Specifies the Bin Load.';
                    ExtendedDatatype = Ratio;
                }
                field(NoOfBins_G2; NoOfBins_G)
                {
                    ApplicationArea = All;
                    Caption = 'No. of Bins';
                    ToolTip = 'Specifies the No. of Bins.';
                    Editable = false;
                }
                field(NoOfEmptyBins_G2; NoOfEmptyBins_G)
                {
                    ApplicationArea = All;
                    Caption = 'No. of empty Bins';
                    ToolTip = 'Specifies the No. of empty Bins.';
                    Editable = false;
                }
                field(AvgBin_G2; AvgBin_G)
                {
                    ApplicationArea = All;
                    Caption = 'Avg. Inventory on Bin';
                    ToolTip = 'Specifies the Avg. Inventory on Bin.';
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                }
                field(Inventory_G2; Inventory_G)
                {
                    ApplicationArea = All;
                    Caption = 'Inventory';
                    ToolTip = 'Specifies the Inventory.';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                }
            }
            group(Picking)
            {
                Caption = 'Picking';
                field(Picks_G2; Picks_G)
                {
                    ApplicationArea = All;
                    Caption = 'No. of Picks';
                    ToolTip = 'Specifies the No. of Picks.';
                    DecimalPlaces = 0 : 0;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        UpdateInfoVars();
    end;

    trigger OnOpenPage()
    begin
        UpdateInfoVars();
    end;

    var
        Location_GT: Record Location;
        LocationCode_G: Code[10];
        NoOfBins_G: Integer;
        NoOfEmptyBins_G: Integer;
        LoadFactor_G: Decimal;
        Inventory_G: Decimal;
        AvgBin_G: Decimal;
        Picks_G: Decimal;

    procedure UpdateInfoVars()
    var
        Bin_LT: Record Bin;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        PackageLine_LT: Record "BET FN Package Line";
        PackageLineArchive_LT: Record "BET FN Package Line Archive";
        BinTypeFilter_L: Text;
    begin
        Location_GT.Get(LocationCode_G);

        //Bestand
        Clear(Inventory_G);
        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Location Code");
        ItemLedgerEntry_LT.SetRange("Location Code", LocationCode_G);
        ItemLedgerEntry_LT.CalcSums(Quantity);
        Inventory_G := ItemLedgerEntry_LT.Quantity;

        //Stellplatzauslastung
        Clear(NoOfBins_G);
        Clear(NoOfEmptyBins_G);
        Clear(LoadFactor_G);
        Clear(AvgBin_G);

        Bin_LT.Reset();
        Bin_LT.SetFilter("Bin Type Code", BinTypeFilter_L);
        Bin_LT.SetRange("Location Code", LocationCode_G);
        NoOfBins_G := Bin_LT.Count;

        Bin_LT.SetRange(Empty, true);
        NoOfEmptyBins_G := Bin_LT.Count;

        Clear(LoadFactor_G);
        if NoOfBins_G <> 0 then
            LoadFactor_G := Round((NoOfBins_G - NoOfEmptyBins_G) / NoOfBins_G * 10000, 1);

        if (NoOfBins_G - NoOfEmptyBins_G) > 0 then
            AvgBin_G := Round(Inventory_G / (NoOfBins_G - NoOfEmptyBins_G), 0.1);

        PackageLine_LT.Reset();
        PackageLine_LT.SetCurrentKey("Location Code", "Create at Date");
        PackageLine_LT.SetRange("Location Code", LocationCode_G);
        PackageLine_LT.SetRange("Create at Date", WorkDate());
        PackageLine_LT.CalcSums(Quantity);

        PackageLineArchive_LT.Reset();
        PackageLineArchive_LT.SetCurrentKey("Location Code", "Create at Date");
        PackageLineArchive_LT.SetRange("Location Code", LocationCode_G);
        PackageLineArchive_LT.SetRange("Create at Date", WorkDate());
        PackageLineArchive_LT.CalcSums(Quantity);

        Picks_G := PackageLine_LT.Quantity + PackageLineArchive_LT.Quantity;
    end;

    procedure SetLocation(LocationCode_P: Code[10])
    begin
        LocationCode_G := LocationCode_P;
        UpdateInfoVars();
        CurrPage.Update(false);
    end;
}

