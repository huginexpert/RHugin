\name{hugin.class.collection.parse}
\alias{hugin.class.collection.parse}

\title{Parse Classes from a NET File or String}

\description{
Parse a NET specification of classes and store them in an RHugin class
collection.  The input can be either the name of a file or an inline NET string.
}

\usage{
hugin.class.collection.parse(net_string_or_file_name, class_collection = NULL)
}

\arguments{
  \item{net_string_or_file_name}{either the path to a text file containing a
    NET specification of classes, or the NET specification itself as a string.}
  \item{class_collection}{an optional existing RHugin class collection into
    which the parsed classes are loaded.  If \code{NULL} (the default), a new
    class collection is created automatically.}
}

\details{
If an instance of a class not present in \code{class_collection} (or the newly
created one) is declared in the NET specification, the parser may attempt to
resolve it from the file if \code{net_string_or_file_name} was interpreted as a
file path.  When the argument is treated as an inline string, such resolution is
not possible and all referenced classes must already be present.

On parse failure the function attempts to preserve the initial contents of
\code{class_collection} by discarding any partially created classes.
}

\value{
An RHugin class collection containing the parsed classes, or \code{NULL} if
parsing failed entirely and no classes could be loaded.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_net_parse_classes}.
}

\examples{
file_name <- system.file("demo", "test_oobn.oobn", package = "RHugin")
if (nzchar(file_name)) {
  cc <- hugin.class.collection.parse(file_name)
}
}

\keyword{programming}
