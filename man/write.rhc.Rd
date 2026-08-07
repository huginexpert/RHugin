\name{write.rhc}
\alias{write.rhc}

\title{Write an RHugin Class to a File}

\description{
Save an RHugin class as a file in HKB, NET, or OOBN format.
}

\usage{
write.rhc(class, filename, type = c("oobn", "hkb", "net"), password = NULL)
}

\arguments{
  \item{class}{an RHugin class object.}
  \item{filename}{a character string specifying the file path where the class
    should be saved.}
  \item{type}{the format of the output file.  Either \code{"oobn"}, \code{"hkb"},
    or \code{"net"}.}
  \item{password}{an optional character string used to password-protect the file.
    Only applicable when \code{type = "hkb"}; a warning is issued if a password
    is supplied for NET or OOBN formats.}
}

\details{
When \code{type = "hkb"}, the class is saved in HUGIN's binary Knowledge Base
format.  If a \code{password} is provided the file can only be loaded by
supplying the same password.

When \code{type = "net"} or \code{type = "oobn"}, the class is saved as a plain
text NET specification file.  These formats are convenient for distributing the
class (e.g., via email) and can be inspected or edited in a text editor.  Any
\code{password} argument is ignored and a warning is produced.
}

\value{
A \code{NULL} value is invisibly returned.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_class_save_as_net}.
}

\seealso{
\code{\link{write.rhcc}} to save an entire class collection;
\code{\link{hugin.class.collection.parse}} to parse classes from a NET file or string.
}

\examples{
# Create a class collection and a class with an OOBN structure
cc <- hugin.class.collection()
main_class <- hugin.class(cc, "sensor")

add.class.node(main_class, "Signal", states = c("present", "absent"))
add.class.node(main_class, "Noise", states = c("high", "low"))
add.edge(main_class, "Signal", "Noise")

set.node.output(main_class, "Noise")

# Write the class as an OOBN file
write.rhc(main_class, "sensor.oobn", type = "oobn")
}

\keyword{programming}
