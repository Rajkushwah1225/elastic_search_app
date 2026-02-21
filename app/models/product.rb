class Product < ApplicationRecord
  include Elasticsearch::Model
  include Elasticsearch::Model::Callbacks

  settings do
    mappings dynamic: false do
      indexes :name, type: :text
      indexes :description, type: :text
      indexes :category, type: :keyword
      indexes :price, type: :float
    end
  end

  def self.search(query)
    __elasticsearch__.search(
      {
        query: {
          multi_match: {
            query: query,
            fields: ['name^5', 'description'],
            fuzziness: 'AUTO'
          }
        }
      }
    )
  end
end
