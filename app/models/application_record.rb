class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class

  # Disable Rails Single Table Inheritance (STI) globally
  # because 'type' is a common column name in the existing Prisma schema.
  self.inheritance_column = :_type_disabled

  # Override standard Rails timestamp names to match Prisma's camelCase columns
  def self.timestamp_attributes_for_create
    ['createdAt']
  end

  def self.timestamp_attributes_for_update
    ['updatedAt']
  end
end
