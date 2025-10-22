codeunit 50221 "EcoParticipation Subscriptions"
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterAssignFieldsForNo', '', true, true)]
    local procedure OnAfterAssignFieldsForNo(var SalesLine: Record "Sales Line"; var xSalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    var
        EcoParticipationMgt: Codeunit "EcoParticipation Mgt";
    begin
        // Message('Event déclenché pour article %1', SalesLine."No.");
        if SalesLine.Type = SalesLine.Type::Item then
            EcoParticipationMgt.AddEcoParticipationLines(SalesLine);
    end;
    //     [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterDelete', '', true, true)]
    // local procedure OnAfterDeleteSalesLine(var Rec: Record "Sales Line"; var xRec: Record "Sales Line")
    // var
    //     EcoParticipationMgt: Codeunit "EcoParticipation Mgt";
    // begin
    //     if Rec.Type = Rec.Type::Item then
    //         EcoParticipationMgt.RemoveEcoParticipationLines(Rec);
    // end;

}
