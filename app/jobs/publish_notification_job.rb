class PublishNotificationJob < ApplicationJob
  queue_as :default

  # Notify each of the author's followers that a new article was published.
  def perform(article_id)
    article = Article.find_by(id: article_id)
    return unless article

    article.user.followers.each do |follower|
      # Delivery is omitted in this example app; log the notification instead.
      Rails.logger.info("Notifying user #{follower.id} about article #{article.id}")
    end
  end
end
