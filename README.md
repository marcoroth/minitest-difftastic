# Minitest::Difftastic

A Minitest Plugin which uses [`difftastic`](https://github.com/Wilfred/difftastic) (via [`difftastic-ruby`](https://github.com/joeldrapper/difftastic-ruby)) to show the diffs for failing assertions.

Also works for Rails tests using `ActiveSupport::TestCase`.

## Try it yourself

Clone this repo, run `bundle install` and then `bundle exec rake examples` in your terminal.

```shell
bundle exec rake examples
```

You will get a few failing assertions printed to your terminal.

```
Failure:
Examples::AssertEqual#test_assert_equal [examples/assert_equal.rb:8]:

Expected                      Actual
1 "Hello World"               1 "Hello Difftastic"
```

You can also look at the source code for the examples in the [`examples/`](https://github.com/marcoroth/minitest-difftastic/tree/main/examples) folder.

## Screenshots

### Integers

![Integers Comparison](./screenshots/integers.png)

### Strings

![Strings Comparison](./screenshots/strings.png)

### Objects

![Objects Comparison](./screenshots/objects.png)

### Nested Objects

![Nested Objects Comparison](./screenshots/nested_objects.png)

## Installation

Install the gem and add to the application's Gemfile `test` group by executing:

```shell
bundle add minitest-difftastic --group=test
```

If bundler is not being used to manage dependencies, install the gem by executing:

```shell
gem install minitest-difftastic
```

### Minitest 6

Minitest doesn't load plugin automatically, so you need to call 
```ruby
# (typically in test/test_helper.rb)
# either
Minitest.load :difftastic
# or
Minitest.load_plugins # To load all plugins, like Minitest 5 did
```

## Usage

The plugin will be automatically detected and picked up by Minitest if you have it added to the Gemfile of your application.

### Configuration

You can configure the output in your `test/test_helper.rb`:

```ruby
require "minitest/difftastic"

Minitest::Difftastic.configure do |config|
  config.color = :auto
  config.context = 10
  config.width = 120
end
```

| Option | Default | Description |
|---|---|---|
| `color` | On, unless `NO_COLOR` is set | `:always`, `:never` or `:auto`. With `:auto`, colors are only used if the output is a terminal and `NO_COLOR` isn't set. |
| `context` | `3` | The number of unchanged lines to show around a change. |
| `max_items` | `10` | The number of items to show per array, hash or object. |
| `max_depth` | `5` | The number of nested levels to show. |
| `width` | Width of the terminal | The number of columns to use for the output. |

If the objects only differ beyond `max_items` or `max_depth`, the limits are raised until the difference is visible. To always show the full objects, set `context`, `max_items` and `max_depth` to high numbers.

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake test` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

The diffs in the tests and the output of the examples in the `examples/` folder are checked against the snapshots in `test/snapshots/` using [`insta`](https://github.com/marcoroth/insta). If the output changes, run `bundle exec insta review` after running the tests to review and accept the new snapshots.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/marcoroth/minitest-difftastic. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [code of conduct](https://github.com/marcoroth/minitest-difftastic/blob/main/CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the [MIT License](LICENSE.txt).

## Code of Conduct

Everyone interacting in the `Minitest::Difftastic` project's codebases, issue trackers, chat rooms and mailing lists is expected to follow the [code of conduct](https://github.com/marcoroth/minitest-difftastic/blob/main/CODE_OF_CONDUCT.md).
