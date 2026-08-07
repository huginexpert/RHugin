\name{write.rhcc}
\alias{write.rhcc}

\title{Write an RHugin Class Collection to a File}

\description{
Save an RHugin class collection as a file in HKB, NET, or OOBN format.
}

\usage{
write.rhcc(cc, filename, type = c("hkb", "net", "oobn"), password = NULL)
}

\arguments{
  \item{cc}{an RHugin class collection.}
  \item{filename}{a character string specifying the file path where the class
    collection should be saved.}
  \item{type}{the format of the output file.  Either \code{"hkb"}, \code{"net"},
    or \code{"oobn"}.}
  \item{password}{an optional character string used to password-protect the file.
    Only applicable when \code{type = "hkb"}; a warning is issued if a password
    is supplied for NET or OOBN formats.}
}

\details{
When \code{type = "hkb"}, the class collection is saved in HUGIN's binary
Knowledge Base format.  If a \code{password} is provided the file can only be
loaded by supplying the same password.

When \code{type = "net"} or \code{type = "oobn"}, the class collection is saved
as a plain text NET specification file.  This is convenient when you must send
the object-oriented model via email, since the resulting NET specification
is self-contained.  Any \code{password} argument is ignored and a warning is
produced.
}

\value{
A \code{NULL} value is invisibly returned.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_cc_save_as_kb}, \code{h_cc_save_as_net}.
}

\seealso{
\code{\link{write.rhc}} to save a single class;
\code{\link{hugin.class.collection.parse}} to parse classes from a NET file or string.
}

\examples{
# Create a class collection and classes forming an OOBN
cc <- hugin.class.collection()
sensor <- hugin.class(cc, "sensor")

add.class.node(sensor, "Signal", states = c("present", "absent"))
add.class.node(sensor, "Noise", states = c("high", "low"))
add.edge(sensor, "Signal", "Noise")

set.node.output(sensor, "Noise")

# Write the class collection as an OOBN file
write.rhcc(cc, "sensor.oobn", type = "oobn")
}

\keyword{programming}
