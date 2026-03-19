
namespace BeTerna.Fashion.Inventory.Availability.Document;

using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Sales.Document;

codeunit 5407533 "Availability Document Facade"
{
    Access = Public;

    var
        IAvailabilityDocumentCalculation: Interface "I Availability Document Calculation";

    procedure CalcLocationInformation(DocumentType: Enum "Avail Doc Document Type"; LocationCode: Code[10]; CompanyName: Text[30]): Dictionary of [Integer, List of [Text]]
    var
        LocationInformationDictionary: Dictionary of [Integer, List of [Text]];
    begin
        LocationInformationDictionary := GetImplementation(DocumentType).CalcLocationInformation(LocationCode, CompanyName);
        exit(LocationInformationDictionary);
    end;

    procedure CalcDocumentDate(DocumentType: Enum "Avail Doc Document Type";
                               var AvailabilityEntry: Record "Availability Entry";
                               var NextEntryNo: Integer;
                               SalesLine: Record "Sales Line";
                               LocationInformationDictionary: Dictionary of [Integer, List of [Text]];
                               DateForOverduePositiveAdjustments: Date;
                               PlanAvailabilityDate: Date): Boolean
    begin
        exit(GetImplementation(DocumentType).CalcDocumentDate(AvailabilityEntry, NextEntryNo, SalesLine, LocationInformationDictionary, DateForOverduePositiveAdjustments, PlanAvailabilityDate));
    end;

    procedure CalcDocumentQty(DocumentType: Enum "Avail Doc Document Type";
                              AvailabilityEntry: Record "Availability Entry";
                              LocationInformationDictionary: Dictionary of [Integer, List of [Text]];
                              StartDate: Date;
                              EndDate: Date): Decimal
    begin
        exit(GetImplementation(DocumentType).CalcDocumentQty(AvailabilityEntry, LocationInformationDictionary, StartDate, EndDate));
    end;

    procedure SetDocumentLines(DocumentType: Enum "Avail Doc Document Type";
                               var AvailabilityDocumentAssigned: Record "Availability Document Assigned";
                               var NextEntryNo: Integer;
                               AvailabilityEntry: Record "Availability Entry";
                               LocationInformationDictionary: Dictionary of [Integer, List of [Text]])
    begin
        GetImplementation(DocumentType).GetDocuments(AvailabilityDocumentAssigned, NextEntryNo, AvailabilityEntry, LocationInformationDictionary);
    end;

    procedure OpenPage(DocumentType: Enum "Avail Doc Document Type"; Variant: Variant)
    begin
        GetImplementation(DocumentType).OpenPage(Variant);
    end;

    local procedure GetImplementation(DocumentType: Enum "Avail Doc Document Type"): Interface "I Availability Document Calculation"
    begin
        IAvailabilityDocumentCalculation := DocumentType;
        exit(IAvailabilityDocumentCalculation);
    end;
}