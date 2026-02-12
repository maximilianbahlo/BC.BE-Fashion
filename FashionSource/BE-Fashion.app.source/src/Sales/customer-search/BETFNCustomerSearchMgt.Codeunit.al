codeunit 5079233 "BET FN Customer Search Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Customer Search" = rid,
                      tabledata "BET FN Related Items Buffer" = rimd,
                      tabledata "BET FN Related Sales Order Buf" = rimd,
                      tabledata "Customer" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Sales Invoice Line" = r,
                      tabledata "Sales Line" = r;

    var
        ParaTallSmall_G: Code[10];
        Window_G: Dialog;
        Count_G: Integer;
        MaxNoOfEntries_G: Integer;
        Total_G: Integer;
        CustomerLbl: Label 'Customer';
        FilteringCustomersLbl: Label 'Filtering Customers';
        StepLbl: Label 'Step';
        SearchOption_G: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen";

    procedure SetSearchOptions(SearchOption_P: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen"; ParaTallSmall_P: Code[10]; MaxNoOfEntries_P: Integer)
    begin
        SearchOption_G := SearchOption_P;
        ParaTallSmall_G := ParaTallSmall_P;
        MaxNoOfEntries_G := MaxNoOfEntries_P;
    end;

    procedure CustomerSearch(var SearchTable_PT: Record "BET FN Customer Search")
    var
        SearchTable_LT: Record "BET FN Customer Search";
    begin
        //ML THK 12.04.12
        SearchTable_LT.Reset();
        SearchTable_LT.CopyFilters(SearchTable_PT);
        SearchTable_PT.Reset();
        SearchTable_PT.DeleteAll();
        SearchTable_PT.CopyFilters(SearchTable_LT);

        Window_G.Open('#1##########' + ' ' + '@2@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\' +
                      '#3##########' + ' ' + '#4##############################');
        Window_G.Update(1, CustomerLbl);
        Window_G.Update(3, StepLbl);

        PreSearchCustomers(SearchTable_PT);    // LW
    end;

    local procedure PreSearchCustomers(var SearchTable_PT: Record "BET FN Customer Search")
    var
        Customer_LT: Record Customer;
        MaxCount_L: Integer;
    begin
        Customer_LT.Reset();
        if SearchTable_PT.GetFilter("Customer No. Filter") <> '' then
            Customer_LT.SetFilter("No.", GetFilterString(SearchTable_PT.GetFilter("Customer No. Filter")));

        if SearchTable_PT.GetFilter("Name Filter") <> '' then
            Customer_LT.SetFilter(Name, GetFilterString(SearchTable_PT.GetFilter("Name Filter")));

        if SearchTable_PT.GetFilter("Address Filter") <> '' then
            Customer_LT.SetFilter(Address, GetFilterString(SearchTable_PT.GetFilter("Address Filter")));

        if SearchTable_PT.GetFilter("Post Code Filter") <> '' then
            Customer_LT.SetFilter("Post Code", GetFilterString(SearchTable_PT.GetFilter("Post Code Filter")));

        if SearchTable_PT.GetFilter("City Filter") <> '' then
            Customer_LT.SetFilter(City, GetFilterString(SearchTable_PT.GetFilter("City Filter")));

        if SearchTable_PT.GetFilter("Country/Region Filter") <> '' then
            Customer_LT.SetFilter("Country/Region Code", GetFilterString(SearchTable_PT.GetFilter("Country/Region Filter")));

        Window_G.Update(4, FilteringCustomersLbl);
        if Customer_LT.FindSet() then begin
            Total_G := Customer_LT.Count();
            Count_G := 0;

            repeat
                if not SearchTable_PT.Get(Customer_LT."No.") then
                    if DetailSearchCustomers(SearchTable_PT, Customer_LT) then
                        MaxCount_L += 1;

                Count_G += 1;
                Window_G.Update(2, Round(Count_G / Total_G * 10000, 1));
            until (Customer_LT.Next() = 0) or
                  ((MaxCount_L = MaxNoOfEntries_G) and (MaxNoOfEntries_G <> 0));
        end;

        Window_G.Close();
    end;

    local procedure DetailSearchCustomers(var SearchTable_PT: Record "BET FN Customer Search"; var Customer_PT: Record Customer): Boolean
    var
        SalesLine_LT: Record "Sales Line";
        Copy_L: Boolean;
    begin
        Copy_L := true;

        //Artikelfilter
        if SearchTable_PT.GetFilter(SearchTable_PT."Item No. Filter") <> '' then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetCurrentKey("No.",/*"Cust. Item No.",*/"Location Code", "Sell-to Customer No.");
            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
            SalesLine_LT.SetFilter("No.", SearchTable_PT.GetFilter(SearchTable_PT."Item No. Filter"));
            SalesLine_LT.SetRange("Sell-to Customer No.", Customer_PT."No.");
            if SalesLine_LT.IsEmpty() then
                Copy_L := false;
        end;

        if Copy_L then begin
            SearchTable_PT.Init();
            SearchTable_PT."Customer No." := Customer_PT."No.";
            SearchTable_PT.Name := Customer_PT.Name;
            SearchTable_PT."Name 2" := Customer_PT."Name 2";
            SearchTable_PT.Address := Customer_PT.Address;
            SearchTable_PT."Address 2" := Customer_PT."Address 2";
            SearchTable_PT."Post Code" := Customer_PT."Post Code";
            SearchTable_PT.City := Customer_PT.City;
            SearchTable_PT."Country/Region Code" := Customer_PT."Country/Region Code";
            SearchTable_PT.Insert();
        end;

        exit(Copy_L);

    end;

    local procedure GetFilterString(FilterString_P: Text): Text
    begin
        if FilterString_P <> '' then
            case SearchOption_G of
                0:
                    exit(ParaTallSmall_G + FilterString_P);
                1:
                    exit(ParaTallSmall_G + FilterString_P + '*');
                2:
                    exit(ParaTallSmall_G + '*' + FilterString_P + '*');
            end;
    end;

    procedure GetCustItems(var SearchTable_PT: Record "BET FN Customer Search"; var RelatedItems_PT: Record "BET FN Related Items Buffer")
    var
        SalesInvLine_LT: Record "Sales Invoice Line";
        SalesLine_LT: Record "Sales Line";
    begin
        RelatedItems_PT.Reset();
        RelatedItems_PT.DeleteAll();

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Sell-to Customer No.");
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetFilter("Sell-to Customer No.", SearchTable_PT."Customer No.");
        if SearchTable_PT.GetFilter("Season Filter") <> '' then
            SalesLine_LT.SetFilter("BET FN Order Season", SearchTable_PT.GetFilter("Season Filter"));
        if SearchTable_PT.GetFilter("Item No. Filter") <> '' then
            SalesLine_LT.SetFilter("No.", SearchTable_PT.GetFilter("Item No. Filter"));
        if SalesLine_LT.FindSet() then
            repeat
                if not RelatedItems_PT.Get(SalesLine_LT."Sell-to Customer No.", SalesLine_LT."No.") then begin
                    RelatedItems_PT.Init();
                    RelatedItems_PT."Customer No." := SalesLine_LT."Sell-to Customer No.";
                    RelatedItems_PT.Validate("Item No.", SalesLine_LT."No.");
                    RelatedItems_PT.Insert();
                end;
            until SalesLine_LT.Next() = 0;

        //Historie
        SalesInvLine_LT.Reset();
        SalesInvLine_LT.SetCurrentKey("Sell-to Customer No.");
        SalesInvLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesInvLine_LT.SetFilter("Sell-to Customer No.", SearchTable_PT."Customer No.");
        if SearchTable_PT.GetFilter("Season Filter") <> '' then
            SalesInvLine_LT.SetFilter("BET FN Order Season", SearchTable_PT.GetFilter("Season Filter"));
        if SearchTable_PT.GetFilter("Item No. Filter") <> '' then
            SalesInvLine_LT.SetFilter("No.", SearchTable_PT.GetFilter("Item No. Filter"));
        if SalesInvLine_LT.FindSet() then
            repeat
                if not RelatedItems_PT.Get(SalesInvLine_LT."Sell-to Customer No.", SalesInvLine_LT."No.") then begin
                    RelatedItems_PT.Init();
                    RelatedItems_PT."Customer No." := SalesInvLine_LT."Sell-to Customer No.";
                    RelatedItems_PT.Validate("Item No.", SalesInvLine_LT."No.");
                    RelatedItems_PT.Insert();
                end;
            until SalesInvLine_LT.Next() = 0;
    end;

    procedure GetCustOrders(var SearchTable_PT: Record "BET FN Customer Search"; var RelatedOrders_PT: Record "BET FN Related Sales Order Buf")
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine2_LT: Record "Sales Line";
        SalesLine_LT: Record "Sales Line";
        UserMgt_LC: Codeunit "User Setup Management";
    begin
        RelatedOrders_PT.Reset();
        RelatedOrders_PT.DeleteAll();

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Sell-to Customer No.");
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("Sell-to Customer No.", SearchTable_PT."Customer No.");
        SalesLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
        if SearchTable_PT.GetFilter("Item No. Filter") <> '' then
            SalesLine_LT.SetFilter("No.", SearchTable_PT.GetFilter("Item No. Filter"));
        if UserMgt_LC.GetSalesFilter() <> '' then
            SalesLine_LT.SetRange("Responsibility Center", UserMgt_LC.GetSalesFilter());

        if SearchTable_PT.GetFilter("Season Filter") <> '' then
            SalesLine_LT.SetFilter("BET FN Order Season", SearchTable_PT.GetFilter("Season Filter"));
        if SalesLine_LT.FindSet() then begin
            repeat
                RelatedOrders_PT.Reset();
                RelatedOrders_PT.SetRange("Item No.", '');  // nicht pro Artikel anzeigen
                RelatedOrders_PT.SetRange("Order No.", SalesLine_LT."Document No.");  // Prüfung
                if not RelatedOrders_PT.FindFirst() then begin
                    SalesHeader_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.");

                    RelatedOrders_PT.Init();
                    RelatedOrders_PT."Item No." := '';
                    RelatedOrders_PT."Order No." := SalesLine_LT."Document No.";
                    RelatedOrders_PT."Sell-to Customer No." := SalesLine_LT."Sell-to Customer No.";
                    RelatedOrders_PT."Sell-to Name" := SalesHeader_LT."Sell-to Customer Name";
                    RelatedOrders_PT."First Delivery Date" := SalesLine_LT."Shipment Date";
                    RelatedOrders_PT.Insert();

                    Clear(SalesLine2_LT);
                    SalesLine2_LT.Reset();
                    SalesLine2_LT.SetCurrentKey("Document Type", Type, "No.", "Shipment Date", "BET FN Size Run",
                                               "BET FN Colour", "Document No.", "Location Code", "BET FN Size", "Sell-to Customer No.");
                    SalesLine2_LT.CopyFilters(SalesLine_LT);
                    SalesLine2_LT.SetRange("Document No.", SalesLine_LT."Document No.");
                    SalesLine2_LT.SetRange("Outstanding Quantity");
                    if not SalesLine2_LT.IsEmpty() then begin
                        SalesLine2_LT.CalcSums("Outstanding Quantity", "Outstanding Amount", Quantity);
                        RelatedOrders_PT."Outstanding Quantity" := SalesLine2_LT."Outstanding Quantity";
                        RelatedOrders_PT."Outstanding Amount" := SalesLine2_LT."Outstanding Amount";
                        RelatedOrders_PT."Qty. shipped" := SalesLine2_LT.Quantity - SalesLine2_LT."Outstanding Quantity";
                        RelatedOrders_PT.Modify();
                    end;
                end else begin
                    if RelatedOrders_PT."First Delivery Date" > SalesLine_LT."Shipment Date" then
                        RelatedOrders_PT."First Delivery Date" := SalesLine_LT."Shipment Date";
                    // if RelatedOrders_PT."Last Delivery Date" < SalesLine_LT."Shipment Date To" then
                    // RelatedOrders_PT."Last Delivery Date" := SalesLine_LT."Shipment Date To";
                    RelatedOrders_PT.Modify();
                end;
            until SalesLine_LT.Next() = 0;
            RelatedOrders_PT.Reset();

        end;
    end;

}
