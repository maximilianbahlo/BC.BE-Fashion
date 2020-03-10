report 5079410 "Select Item Printjob"
{
    // BEDAV LT 24.03.15 Vorgabemenge auf 1 belegen
    // BEDAV LT 24.03.15 OnInitReport Option initial auf Vorgabemenge

    Caption = 'Select Item Printjob';
    ProcessingOnly = true;

    dataset
    {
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
                    field(Item; Item_G)
                    {
                        Caption = 'Itemno.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Item_LT: Record Item;
                        begin
                            Item_G := '';
                            Item_LT.Reset();
                            if Page.RunModal(0, Item_LT) = Action::LookupOK then
                                Item_G := Item_LT."No.";
                        end;
                    }
                    field(ColourFilter; ColourFilter_G)
                    {
                        Caption = 'Colourfilter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ColAss_LT: Record "Colours Assigned";
                        begin
                            ColourFilter_G := '';
                            ColAss_LT.Reset();
                            ColAss_LT.SetRange("Item No.", Item_G);
                            if Page.RunModal(0, ColAss_LT) = Action::LookupOK then
                                ColourFilter_G := ColAss_LT."Colour Code";
                        end;
                    }
                    field(SizeRunFilter; SizeRunFilter_G)
                    {
                        Caption = 'Size Run Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            SizeRunsAss_LT: Record "Size Runs Assigned";
                        begin
                            SizeRunFilter_G := '';
                            SizeRunsAss_LT.Reset();
                            SizeRunsAss_LT.SetRange("Item No.", Item_G);
                            if Page.RunModal(0, SizeRunsAss_LT) = Action::LookupOK then
                                SizeRunFilter_G := SizeRunsAss_LT."Size Run";
                        end;
                    }
                    field(SizeFilter; SizeFilter_G)
                    {
                        Caption = 'Size Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            SizesAss_LT: Record "Sizes Assigned";
                        begin
                            SizeFilter_G := '';
                            SizesAss_LT.Reset();
                            SizesAss_LT.SetRange("Size Run", SizeRunFilter_G);
                            if Page.RunModal(0, SizesAss_LT) = Action::LookupOK then
                                SizeFilter_G := SizesAss_LT.Size;
                        end;
                    }
                    field(Location; Location_G)
                    {
                        Caption = 'Location';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Location_LT: Record Location;
                        begin
                            Location_G := '';
                            Location_LT.Reset();
                            if Page.RunModal(0, Location_LT) = Action::LookupOK then
                                Location_G := Location_LT.Code;
                        end;
                    }
                    field(Qty; QtyOption_G)
                    {
                        Caption = 'Quantity';

                        trigger OnValidate()
                        begin
                            QtyOptionGOnAfterValidate();
                        end;
                    }
                    field(DefaultQty; DefaultQty_G)
                    {
                        Caption = 'Default Quantity';
                        MinValue = 0;
                        Visible = DefaultQtyVisible;
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            DefaultQtyVisible := true;
        end;

        trigger OnOpenPage()
        begin
            DefaultQty_G := 1;   //BEDAV LT 24.03.15 initial 1 statt 0
            if QtyOption_G = QtyOption_G::Bestand then
                DefaultQtyVisible := false
            else
                DefaultQtyVisible := true;
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        QtyOption_G := QtyOption_G::Vorgabemenge; //BEDAV LT 24.03.15
    end;

    trigger OnPreReport()
    var
        CreatePrintjob_LC: Codeunit "Create Printjob";
    begin
        Clear(CreatePrintjob_LC);
        CreatePrintjob_LC.InsertItemToPrintjob(Printjob_GT, Item_G, Location_G, ColourFilter_G, SizeRunFilter_G, SizeFilter_G, QtyOption_G,
                                               DefaultQty_G);
    end;

    var
        Printjob_GT: Record Printjob;
        Item_G: Code[20];
        Location_G: Code[10];
        ColourFilter_G: Code[50];
        SizeRunFilter_G: Code[10];
        SizeFilter_G: Code[10];
        QtyOption_G: Option Bestand,Vorgabemenge;
        DefaultQty_G: Integer;
        [InDataSet]
        DefaultQtyVisible: Boolean;

    [Scope('OnPrem')]
    procedure SetPrintjob(Printjob_PT: Record Printjob)
    begin
        Printjob_GT := Printjob_PT;
    end;

    local procedure QtyOptionGOnAfterValidate()
    begin
        DefaultQty_G := 0;
        if QtyOption_G = QtyOption_G::Bestand then
            DefaultQtyVisible := false
        else
            DefaultQtyVisible := true;
    end;
}

