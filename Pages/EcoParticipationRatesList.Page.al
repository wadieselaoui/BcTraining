page 50227 "EcoParticipation Rates List"
{
    Caption = 'Eco-participation scales', comment = 'FRA="Barèmes éco-participation"';
    PageType = List;
    SourceTable = "EcoParticipation Rates";
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Start Date"; Rec."Start Date") { ApplicationArea = All; }
                field("EcoParticipation Code"; Rec."EcoParticipation Code") { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field("Unit of Measure Code"; Rec."Unit of Measure Code") { ApplicationArea = All; }
                field("Unit Price Excl. VAT"; Rec."Unit Price Excl. VAT") { ApplicationArea = All; }
            }
        }
    }
    actions
    {
        area(processing)
        {
            action(ViewCard)
            {
                Caption = 'Edit Rate', Comment = 'FRA="Modifier barème"';
                ApplicationArea = All;
                Image = EditLines;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = page "EcoParticipation Rates Card";
                RunPageMode = Edit;
            }
        }
    }
}



