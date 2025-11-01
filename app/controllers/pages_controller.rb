class PagesController < ApplicationController
    def index
        @projects = Project.where(published: true).order(created_at: :desc)
        @experiences = Experience.order(position_order: :asc)
        @educations = Education.order(start_year: :desc)
        
        @skills = Skill.all
    end
end
