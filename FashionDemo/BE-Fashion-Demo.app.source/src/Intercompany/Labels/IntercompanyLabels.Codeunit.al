namespace BeTerna.Fashion.Demo.Intercompany;

codeunit 5594402 "Intercompany Labels"
{
    Access = Internal;

    var
        // ========================================
        // IC PARTNER CODES
        // ========================================
        ICPartnerSalesTok: Label 'FN SALES', Locked = true, MaxLength = 20;
        ICPartnerWarehouseTok: Label 'FN WAREHOUSE', Locked = true, MaxLength = 20;

        // ========================================
        // IC PARTNER NAMES
        // ========================================
        ICPartnerSalesLbl: Label 'Fashion Sales', MaxLength = 100;
        ICPartnerWarehouseLbl: Label 'Fashion Warehouse', MaxLength = 100;

    procedure GetICPartnerSalesTok(): Code[20]
    begin
        exit(ICPartnerSalesTok);
    end;

    procedure GetICPartnerWarehouseTok(): Code[20]
    begin
        exit(ICPartnerWarehouseTok);
    end;

    procedure GetICPartnerSalesLbl(): Text[100]
    begin
        exit(ICPartnerSalesLbl);
    end;

    procedure GetICPartnerWarehouseLbl(): Text[100]
    begin
        exit(ICPartnerWarehouseLbl);
    end;
}
