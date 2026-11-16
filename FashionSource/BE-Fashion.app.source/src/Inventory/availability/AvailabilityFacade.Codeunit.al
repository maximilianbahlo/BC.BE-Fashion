namespace BeTerna.Fashion.Inventory.Availability;

using BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability.Entry;
using BeTerna.Fashion.Inventory.Availability.Matrix;
using Microsoft.Inventory.Item;
using Microsoft.Sales.Document;

codeunit 5232706 "Availability Facade"
{
    Access = Public;

    var
        IAvailabilityCalculation: Interface "I Availability Calculation";

    procedure SetFilter(var TempAvailabilityParameter: Record "Availability Parameter" temporary; FieldNo: Integer; Value: Variant)
    begin
        GetImplementation().SetFilter(TempAvailabilityParameter, FieldNo, Value);
    end;

    procedure OpenAssignedDocument(AvailabilityDocumentAssigned: Record "Availability Document Assigned"): Boolean
    begin
        exit(GetImplementation().OpenAssignedDocument(AvailabilityDocumentAssigned));
    end;

    procedure AvailabilityEntryOnDrillDownQty(AvailabilityEntry: Record "Availability Entry"; FieldNo: Integer): Boolean
    begin
        exit(GetImplementation().AvailabilityEntryOnDrillDownQty(AvailabilityEntry, FieldNo));
    end;

    procedure Calculate(SalesLine: Record "Sales Line";
                        TempAvailabilityParameter: Record "Availability Parameter" temporary;
                        var AvailabilityEntry_Date: Record "Availability Entry";
                        var AvailabilityEntry_Variant: Record "Availability Entry";
                        var TempAvailabilityEntry: Record "Availability Entry" temporary;
                        var AvailabilityApplyEntry: Record "Availability Apply Entry")
    begin
        GetImplementation().Calculate(SalesLine, TempAvailabilityParameter, AvailabilityEntry_Date, AvailabilityEntry_Variant, TempAvailabilityEntry, AvailabilityApplyEntry);
    end;

    procedure GetAvailabilityForItems(var TempAvailabilityParameter: Record "Availability Parameter" temporary;
                                      var AvailabilityEntry_Date: Record "Availability Entry";
                                      var AvailabilityEntry: Record "Availability Entry";
                                      var AvailabilityApplyEntry: Record "Availability Apply Entry";
                                      var Availability_Items: Record "Availability Entry";
                                      var ItemVariant: Record "Item Variant")
    var
        AvailCalculationMatrixMgt: Codeunit "Avail Calculation Matrix Mgt";
    begin
        AvailCalculationMatrixMgt.GetAvailabilityForItems(TempAvailabilityParameter, AvailabilityEntry_Date, AvailabilityEntry, AvailabilityApplyEntry, Availability_Items, ItemVariant);
    end;

    procedure GetAvailabilityForVariant(var TempAvailabilityParameter: Record "Availability Parameter" temporary;
                                                ItemVariant: Record "Item Variant";
                                                Date: Date;
                                                LocationCode: Code[10]): Decimal
    var
        AvailCalculationMatrixMgt: Codeunit "Avail Calculation Matrix Mgt";
    begin
        exit(AvailCalculationMatrixMgt.GetAvailabilityForVariant(TempAvailabilityParameter, ItemVariant, Date, LocationCode));
    end;

    procedure GetAvailabilitiesForItemVariant(var TempAvailabilityParameter: Record "Availability Parameter" temporary;
                                              ItemVariant: Record "Item Variant";
                                              Date: Date;
                                              LocationCode: Code[10];
                                              var AvailabilityEntry: Record "Availability Entry";
                                              var AvailabilityApplyEntry: Record "Availability Apply Entry")
    var
        AvailCalculationMatrixMgt: Codeunit "Avail Calculation Matrix Mgt";
    begin
        AvailCalculationMatrixMgt.GetAvailabilitiesForItemVariant(TempAvailabilityParameter, ItemVariant, Date, LocationCode, AvailabilityEntry, AvailabilityApplyEntry);
    end;

    local procedure GetImplementation(): Interface "I Availability Calculation"
    var
        FashionAvailabilityCalc: Codeunit "Fashion Availability Calc";
    begin
        IAvailabilityCalculation := FashionAvailabilityCalc;
        exit(IAvailabilityCalculation);
    end;
}