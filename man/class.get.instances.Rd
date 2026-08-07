\name{class.get.instances}
\alias{class.get.instances}

\title{Get the Instances of a Class}

\description{
Retrieve all instances of an RHugin OOBN class.  Each instance is represented by
an instance node and lives within another class (the container class).  The
function returns a list mapping combined names to the underlying instance nodes.
}

\usage{
class.get.instances(class)
}

\arguments{
  \item{class}{an RHugin class for which instances are sought.}
}

\details{
A class can be instantiated within other classes using \code{\link{hugin.class.instance}}.
Each instantiation creates an instance node in the container class and also creates
output clones for all output nodes of the original class.  Note that the instance
nodes do not belong to \code{class} itself; they belong to whatever containers
instantiate it.

The returned list uses keys formed by concatenating the home-class name with a dot
and the instance node name (e.g., \code{"mainClass.instanceName"}).
}

\value{
A named list where each element is an instance node pointer.  The names follow the
pattern \dQuote{\code{homeClassName}.\code{instanceNodeName}}.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_class_get_instances}.
}

\seealso{
  \code{\link{hugin.class.instance}} to create an instance of a class;
  \code{\link{get.instance.class}} to retrieve the home class of an instance node;
  \code{\link{hugin.class}} to create a class.
}

\examples{
cc <- hugin.class.collection()

# Create a reusable class
c1 <- hugin.class(cc, "FruitClass")
add.class.node(c1, "Apple", states = c("yes", "no"))
set.node.output(c1, "Apple")

# Create a container class and instantiate FruitClass
main <- hugin.class(cc, "Main")
hugin.class.instance(main, c1, "FruitBox1")
hugin.class.instance(main, c1, "FruitBox2")

# Get all instances of FruitClass
instances <- class.get.instances(c1)
}

\keyword{programming}
